From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcp_wrappers: 7.6.q-33 -> 7.6.q-36 and fetch patches from salsa
Date: Fri, 28 Nov 2025 20:31:58 +0000
Message-ID: <465685.rc2572457457@nixpkgs.nixlore.dev>
In-Reply-To: <465685.patch.1df3a50dbbb6@nixpkgs.nixlore.dev>
References: <465685@nixpkgs.nixlore.dev> <465685.patch.1df3a50dbbb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465685#discussion_r2572457457
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcp_wrappers/package.nix b/pkgs/by-name/tc/tcp_wrappers/package.nix
> @@ -1,34 +1,38 @@
> [...]
>    pname = "tcp-wrappers";
>    version = "${vanillaVersion}-${patchLevel}";
>  
>    src = fetchurl {
> -    url = "mirror://debian/pool/main/t/tcp-wrappers/tcp-wrappers_${vanillaVersion}.orig.tar.gz";
> -    sha256 = "0p9ilj4v96q32klavx0phw9va21fjp8vpk11nbh6v2ppxnnxfhwm";
> +    url = "http://ftp.porcupine.org/pub/security/tcp_wrappers_7.6.tar.gz";
> +    sha256 = "sha256-lUPXre33im3gsiHMu9GVLgi1E4cX9K3oFAObtImkMV0=";

```suggestion
    hash = "sha256-lUPXre33im3gsiHMu9GVLgi1E4cX9K3oFAObtImkMV0=";
```
