From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-webring: init at 2024-12-18, nixos/go-webring: init module
Date: Thu, 09 Oct 2025 16:06:37 +0000
Message-ID: <448026.rc2417262796@nixpkgs.nixlore.dev>
In-Reply-To: <448026.patch.0c1b30c8aaee@nixpkgs.nixlore.dev>
References: <448026@nixpkgs.nixlore.dev> <448026.patch.0c1b30c8aaee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448026#discussion_r2417262796
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-webring/package.nix b/pkgs/by-name/go/go-webring/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  vendorHash = "sha256-3PnXB8AfZtgmYEPJuh0fwvG38dtngoS/lxyx3H+rvFs=";
> +
> +  meta = {
> +    mainProgram = "go-webring";
> +    description = "Simple webring implementation";
> +    homepage = "https://git.sr.ht/~amolith/go-webring";
> +    license = lib.licenses.bsd2; # cc0 as well

```suggestion
    license = with lib.licenses; [
      bsd2
      cc0
    ];
```
