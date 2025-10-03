From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.synchronizer: init at 0.1
Date: Fri, 03 Oct 2025 14:29:15 +0000
Message-ID: <448246.rc2402163250@nixpkgs.nixlore.dev>
In-Reply-To: <448246.patch.6c3c3951fb76@nixpkgs.nixlore.dev>
References: <448246@nixpkgs.nixlore.dev> <448246.patch.6c3c3951fb76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448246#discussion_r2402163250
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/synchronizer/default.nix b/pkgs/development/ocaml-modules/synchronizer/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    prelude
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/OCamlPro/synchronizer";
> +    description = "A synchronizer to make datastructures thread-safe.";

```suggestion
    description = "Synchronizer to make datastructures thread-safe";
```
