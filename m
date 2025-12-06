From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rtl88x2bu: unstable-2025-05-29 -> unstable-2025-12-4
Date: Sat, 06 Dec 2025 13:19:13 +0000
Message-ID: <467938.rc2594852413@nixpkgs.nixlore.dev>
In-Reply-To: <467938.patch.9b4efbec266c@nixpkgs.nixlore.dev>
References: <467938@nixpkgs.nixlore.dev> <467938.patch.9b4efbec266c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467938#discussion_r2594852413
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl88x2bu/default.nix b/pkgs/os-specific/linux/rtl88x2bu/default.nix
> @@ -9,13 +9,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "rtl88x2bu";
> -  version = "${kernel.version}-unstable-2025-05-29";
> +  version = "${kernel.version}-unstable-2025-12-4";

```suggestion
  version = "${kernel.version}-unstable-2025-12-04";
```
