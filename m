From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htb-toolkit: init at 1.0.0
Date: Sun, 11 Oct 2026 06:01:02 +0000
Message-ID: <571504.rc4240466800@nixpkgs.nixlore.dev>
In-Reply-To: <571504.rc4218692927@nixpkgs.nixlore.dev>
References: <571504@nixpkgs.nixlore.dev> <571504.rc4218692927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571504#discussion_r4240466800
X-GitHub-Login: fabaff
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

Reverts can be handled with PR as well. No new PR needed could be done in this one.

I suggest to do the revert and then update it. Like pointing to `1.0.0` in `src` and add `changelog` to `meta`.
