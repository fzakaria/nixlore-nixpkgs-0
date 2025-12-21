From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vship: init at 4.0.2
Date: Sun, 21 Dec 2025 04:38:39 +0000
Message-ID: <472730.rc2637540352@nixpkgs.nixlore.dev>
In-Reply-To: <472730.patch.ff52b63e29b1@nixpkgs.nixlore.dev>
References: <472730@nixpkgs.nixlore.dev> <472730.patch.ff52b63e29b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472730#discussion_r2637540352
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vship/vship.nix b/pkgs/development/libraries/vship/vship.nix
> @@ -0,0 +1,50 @@
> [...]
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  buildFlags = lib.optional (!nvidia) "buildall" ++ lib.optional nvidia "buildcudaall";
> +
> +  meta = {
> +    description = "Easy to use high-performance Library for GPU-accelerated visual fidelity metrics with SSIMULACRA2, Butteraugli & CVVDP";
> +    homepage = "https://github.com/Line-fr/Vship";
> +    license = lib.licenses.mit;

```suggestion
    changelog = "https://github.com/Line-fr/Vship/releases/tag/v${version}"
    license = lib.licenses.mit;
```
