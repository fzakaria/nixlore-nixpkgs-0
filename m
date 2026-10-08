From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htb-toolkit: init at 1.0.0
Date: Thu, 08 Oct 2026 12:17:27 +0000
Message-ID: <571504.rc4218792273@nixpkgs.nixlore.dev>
In-Reply-To: <571504.rc4218692927@nixpkgs.nixlore.dev>
References: <571504@nixpkgs.nixlore.dev> <571504.rc4218692927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571504#discussion_r4218792273
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htb-toolkit/package.nix b/pkgs/by-name/ht/htb-toolkit/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  openvpn,
> +  gzip,
> +  killall,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "htb-toolkit";
> +  version = "0-unstable-2026-07-14";

If we should revert the drop PR, should I close this PR? I don't have commit access so I cannot revert it directly from GitHub UI. What I can do is to revert to that commit and open a new PR, that is more or less what I did here (even if here I just copied-paste and retested everything from scratch).
