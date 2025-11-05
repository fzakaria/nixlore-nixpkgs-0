From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stegsnow: init at 20130616-8
Date: Wed, 05 Nov 2025 09:19:08 +0000
Message-ID: <458693.rc2493635036@nixpkgs.nixlore.dev>
In-Reply-To: <458693.patch.d7bf46e113f3@nixpkgs.nixlore.dev>
References: <458693@nixpkgs.nixlore.dev> <458693.patch.d7bf46e113f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458693#discussion_r2493635036
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stegsnow/package.nix b/pkgs/by-name/st/stegsnow/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +      The program SNOW is used to conceal messages in ASCII text by appending whitespace to the end of lines.
> +      Because spaces and tabs are generally not visible in text viewers, the message is effectively hidden from casual observers.
> +      And if the built-in encryption is used, the message cannot be read even if it is detected.
> +    '';
> +    homepage = "https://darkside.com.au/snow/";
> +    license = licenses.asl20;
> +    platforms = lib.platforms.all;
> +    maintainers = with maintainers; [ nikitawootten ];

```suggestion
    maintainers = with lib.maintainers; [ nikitawootten ];
```
