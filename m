From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SML/NJ 2026.1
Date: Thu, 21 May 2026 20:28:02 +0000
Message-ID: <514732.rc3284129068@nixpkgs.nixlore.dev>
In-Reply-To: <514732.patch.cd720d421fbb@nixpkgs.nixlore.dev>
References: <514732@nixpkgs.nixlore.dev> <514732.patch.cd720d421fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514732#discussion_r3284129068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smlnj-legacy/package.nix b/pkgs/by-name/sm/smlnj-legacy/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    done
> +  '';
> +
> +  passthru.updateScript = ./update-legacy.sh;
> +
> +  meta = {
> +    description = "Standard ML of New Jersey, a compiler";
> +    homepage = "http://smlnj.org";

```suggestion
    homepage = "https://smlnj.org";
```
