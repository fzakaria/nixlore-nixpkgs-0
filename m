From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Tue, 17 Mar 2026 08:49:18 +0000
Message-ID: <493229.c4073302933@nixpkgs.nixlore.dev>
In-Reply-To: <493229@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#issuecomment-4073302933
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just realised that your patch adds support for `--file` pointing to a directory, in which case it loads `<file_arg>/{system.nix,default.nix}`. I did not implement this in nixos-rebuild-ng. Do you mind if I drop this?

@rnhmjoj yes I do mind
`default.nix` inside directory was read implicitly through the default behavior of `nix-build` in the first pr that got merged and added the building by attribute support. I think that behavior should apply to `system.nix` too.
