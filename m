From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llr: init at 4.0.7b3
Date: Thu, 05 Mar 2026 22:44:20 +0000
Message-ID: <491148.rc2892776298@nixpkgs.nixlore.dev>
In-Reply-To: <491148.patch.d383e0977e78@nixpkgs.nixlore.dev>
References: <491148@nixpkgs.nixlore.dev> <491148.patch.d383e0977e78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491148#discussion_r2892776298
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llr/package.nix b/pkgs/by-name/ll/llr/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    install -Dm755 llr64 $out/bin/llr
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "LLR is a primality proving program for numbers of the form N = k*b^n +/- 1,
> +  (k < b^n)";

```suggestion
    description = "Primality proving program for numbers of the form N = k*b^n +/- 1, (k < b^n)";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
