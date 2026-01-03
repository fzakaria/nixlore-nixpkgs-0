From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brotato: init at 1.1.13.2
Date: Sat, 03 Jan 2026 01:12:38 +0000
Message-ID: <476437.rc2658623409@nixpkgs.nixlore.dev>
In-Reply-To: <476437.patch.d9c72cf941a7@nixpkgs.nixlore.dev>
References: <476437@nixpkgs.nixlore.dev> <476437.patch.d9c72cf941a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476437#discussion_r2658623409
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brotato/package.nix b/pkgs/by-name/br/brotato/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  meta = with lib; {
> +    description = "The only potato capable of handling 6 weapons at the same time.";
> +    homepage = "https://www.blobfishgames.com/";
> +    license = licenses.unfree;
> +    maintainers = [ lib.maintainers.appsforartists ];
> +    platforms = platforms.linux;
> +    mainProgram = "brotato";
> +  };

```suggestion
  meta = {
    description = "Only potato capable of handling 6 weapons at the same time";
    homepage = "https://www.blobfishgames.com/";
    license = lib.licenses.unfree;
    maintainers = with lib.maintainers; [ appsforartists ];
    platforms = lib.platforms.linux;
    mainProgram = "brotato";
  };
```
