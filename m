From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Sun, 08 Mar 2026 18:05:18 +0000
Message-ID: <486412.rc2902206229@nixpkgs.nixlore.dev>
In-Reply-To: <486412.patch.8d6269a73cd5@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev> <486412.patch.8d6269a73cd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#discussion_r2902206229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotiflac/package.nix b/pkgs/by-name/sp/spotiflac/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +    wrapProgram $out/bin/spotiflac \
> +      --prefix PATH : ${lib.makeBinPath [ ffmpeg_7-headless ]}
> +
> +    runHook postInstall;
> +  '';
> +
> +  vendorHash = "sha256-sSvZ0dGI5LfUR8NQVcvwfmI2pPGIyHQOUPu7mhaH0h4=";

```suggestion
  vendorHash = "sha256-qr8BGu+tJWtR3Uw+incPcA3T7L7wss3JKJ3FwknZ/oI=";
```
