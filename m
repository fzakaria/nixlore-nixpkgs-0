From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] various: refactor and move to pkgs/by-name
Date: Wed, 11 Feb 2026 20:34:09 +0000
Message-ID: <486114.rc2795391127@nixpkgs.nixlore.dev>
In-Reply-To: <486114.rc2789350702@nixpkgs.nixlore.dev>
References: <486114@nixpkgs.nixlore.dev> <486114.rc2789350702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486114#discussion_r2795391127
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polaris-web/package.nix b/pkgs/by-name/po/polaris-web/package.nix

Weird, it seems to work for me. `finalAttrs.src.rev` is referenced in `ldflags` which could be changed to `tag` too, but it works for me if I keep it at `rev`.
