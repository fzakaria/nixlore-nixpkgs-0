From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sasl-xoauth2: init at 0.27
Date: Sun, 10 Aug 2025 18:53:15 +0000
Message-ID: <432579.rc2265399458@nixpkgs.nixlore.dev>
In-Reply-To: <432579.patch.4bf1d7340cda@nixpkgs.nixlore.dev>
References: <432579@nixpkgs.nixlore.dev> <432579.patch.4bf1d7340cda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432579#discussion_r2265399458
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sasl-xoauth2/package.nix b/pkgs/by-name/sa/sasl-xoauth2/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/tarickb/sasl-xoauth2";
> +    description = "SASL plugin for XOAUTH2";
> +    platforms = platforms.linux;
> +    license = licenses.apsl20;
> +    maintainers = with lib.maintainers; [ codgician ];
> +  };

```suggestion
  meta = {
    homepage = "https://github.com/tarickb/sasl-xoauth2";
    description = "SASL plugin for XOAUTH2";
    platforms = lib.platforms.linux;
    license = lib.licenses.apsl20;
    maintainers = with lib.maintainers; [ codgician ];
  };
```
