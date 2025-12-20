From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam-insults: init at unstable-2025-12-19
Date: Sat, 20 Dec 2025 08:27:30 +0000
Message-ID: <472403.rc2636933280@nixpkgs.nixlore.dev>
In-Reply-To: <472403.patch.54c0047b5d4c@nixpkgs.nixlore.dev>
References: <472403@nixpkgs.nixlore.dev> <472403.patch.54c0047b5d4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472403#discussion_r2636933280
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pam-insults/package.nix b/pkgs/by-name/pa/pam-insults/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  gzip,
> +  pam,
> +  gettext,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "pam-insults";
> +  version = "unstable-2025-12-19";

```suggestion
  version = "0.2.2-unstable-2025-12-19";
```
