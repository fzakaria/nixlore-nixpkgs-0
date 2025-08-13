From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf-language-server: init at 0.1.1-unstable-2025-05-21
Date: Wed, 13 Aug 2025 04:26:18 +0000
Message-ID: <432820.rc2272034741@nixpkgs.nixlore.dev>
In-Reply-To: <432820.patch.4a1fe19a1398@nixpkgs.nixlore.dev>
References: <432820@nixpkgs.nixlore.dev> <432820.patch.4a1fe19a1398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432820#discussion_r2272034741
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protobuf-language-server/package.nix b/pkgs/by-name/pr/protobuf-language-server/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    homepage = "https://github.com/lasorda/protobuf-language-server";
> +    license = with licenses; [
> +      asl20
> +      mit
> +    ];
> +    maintainers = with maintainers; [ olk ];
> +    platforms = platforms.all;
> +  };

```suggestion
  meta = {
    description = "Language server implementation for Google Protocol Buffers";
    homepage = "https://github.com/lasorda/protobuf-language-server";
    license = with lib.licenses; [
      asl20
      mit
    ];
    maintainers = with lib.maintainers; [ olk ];
    platforms = lib.platforms.all;
  };
```
