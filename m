From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kakaotalk: init at 25.7.3
Date: Sat, 23 Aug 2025 23:04:37 +0000
Message-ID: <436278.rc2296365410@nixpkgs.nixlore.dev>
In-Reply-To: <436278.patch.974b48876a5b@nixpkgs.nixlore.dev>
References: <436278@nixpkgs.nixlore.dev> <436278.patch.974b48876a5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436278#discussion_r2296365410
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kakaotalk/package.nix b/pkgs/by-name/ka/kakaotalk/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  meta = with lib; {
> +    description = "Instant Messaging App operated by Kakao Corporation in South Korea";
> +    homepage = "https://www.kakaocorp.com/page/service/service/KakaoTalk";
> +    maintainers = with maintainers; [ aanhlongg ];
> +    license = licenses.unfree;
> +    platforms = platforms.linux;
> +    mainProgram = "kakaotalk";
> +  };

```suggestion
  meta = {
    description = "Instant Messaging App operated by Kakao Corporation in South Korea";
    homepage = "https://www.kakaocorp.com/page/service/service/KakaoTalk";
    maintainers = with lib.maintainers; [ aanhlongg ];
    license = lib.licenses.unfree;
    platforms = lib.platforms.linux;
    mainProgram = "kakaotalk";
  };
```
