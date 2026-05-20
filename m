From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kopuz: init at 0.6.0
Date: Wed, 20 May 2026 16:29:16 +0000
Message-ID: <518849.rc3275539871@nixpkgs.nixlore.dev>
In-Reply-To: <518849.patch.aa7cae855436@nixpkgs.nixlore.dev>
References: <518849@nixpkgs.nixlore.dev> <518849.patch.aa7cae855436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518849#discussion_r3275539871
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kopuz/package.nix b/pkgs/by-name/ko/kopuz/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +      --chdir $out/bin
> +      --prefix PATH : ${lib.makeBinPath [ yt-dlp ]}
> +    )
> +  '';
> +
> +  meta = {
> +    description = "Fast, modern music player with Jellyfin and local library support";
> +    homepage = "https://github.com/temidaradev/kopuz";

```suggestion
    homepage = "https://github.com/kopuz-org/kopuz";
```
