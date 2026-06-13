From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] supercollider: re-enable QtWebEngine and enable compiler optimizations
Date: Sat, 13 Jun 2026 20:40:15 +0000
Message-ID: <530004.rc3408579174@nixpkgs.nixlore.dev>
In-Reply-To: <530004.patch.fa06606839c3@nixpkgs.nixlore.dev>
References: <530004@nixpkgs.nixlore.dev> <530004.patch.fa06606839c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530004#discussion_r3408579174
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
> @@ -73,8 +75,9 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [
>      "-DSC_WII=OFF"
> +    "-DCMAKE_BUILD_TYPE=Release"

This is already the default, see https://github.com/NixOS/nixpkgs/blob/2d88c278630eda415353378a9330b84a1e022048/doc/hooks/cmake.section.md?plain=1#L33-L39

```suggestion
```

(same for the plugins thingy)
