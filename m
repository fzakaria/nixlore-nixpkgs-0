From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigfetch: init at 0.23.0
Date: Sun, 05 Oct 2025 19:48:12 +0000
Message-ID: <448939.rc2404637487@nixpkgs.nixlore.dev>
In-Reply-To: <448939.patch.2dc3a4251e30@nixpkgs.nixlore.dev>
References: <448939@nixpkgs.nixlore.dev> <448939.patch.2dc3a4251e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448939#discussion_r2404637487
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zigfetch/package.nix b/pkgs/by-name/zi/zigfetch/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    pciutils
> +  ];
> +
> +  meta = {
> +    description = "Zigfetch is a minimal neofetch/fastfetch like system information tool";

meta should not start with the package name
```suggestion
    description = "Minimal neofetch/fastfetch like system information tool";
```
