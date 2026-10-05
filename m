From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/nix: move nix.nixPath into nix.settings.nix-path"
Date: Mon, 05 Oct 2026 13:19:22 +0000
Message-ID: <570480.c5995282209@nixpkgs.nixlore.dev>
In-Reply-To: <570480@nixpkgs.nixlore.dev>
References: <570480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570480#issuecomment-5995282209
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is that because I miss judged some module priorities and we have overwritten something which we should not? 

Should we add a test case for that? Probably, as otherwise we can easily do the same mistake again.
