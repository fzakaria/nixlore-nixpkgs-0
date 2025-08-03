From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamma-launcher: init at 2.5
Date: Sun, 03 Aug 2025 05:37:09 +0000
Message-ID: <430510.rc2249533252@nixpkgs.nixlore.dev>
In-Reply-To: <430510.patch.f8acacb9ad37@nixpkgs.nixlore.dev>
References: <430510@nixpkgs.nixlore.dev> <430510.patch.f8acacb9ad37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430510#discussion_r2249533252
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gamma-launcher/package.nix b/pkgs/by-name/ga/gamma-launcher/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    tqdm
> +  ];
> +
> +  meta = {
> +    description = "Python cli to download S.T.A.L.K.E.R. GAMMA";
> +    changelog = "https://github.com/Mord3rca/gamma-launcher/releases/tag/v${version}";
> +    homepage = "https://github.com/Mord3rca/gamma-launcher";
> +    license = lib.licenses.gpl3Plus;

Another one I forgot. Sorry.
```suggestion
    homepage = "https://github.com/Mord3rca/gamma-launcher";
    mainProgram = "gamma-launcher";
    license = lib.licenses.gpl3Plus;
```
