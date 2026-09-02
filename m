From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typescript: 5.9.3 -> 7.0.2
Date: Wed, 02 Sep 2026 19:08:43 +0000
Message-ID: <558890.rc3917691132@nixpkgs.nixlore.dev>
In-Reply-To: <558890.patch.71431b4e9ba8@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev> <558890.patch.71431b4e9ba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890#discussion_r3917691132
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imgbrd-grabber/package.nix b/pkgs/by-name/im/imgbrd-grabber/package.nix
> @@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
>        --replace-fail "find_package(Qt6 COMPONENTS " "find_package(Qt6 COMPONENTS NetworkAuth " \
>        --replace-fail "set(QT_LIBRARIES " "set(QT_LIBRARIES Qt6::NetworkAuth "
>  
> -    # the npm build step only runs typescript
> +    # the npm build step only runs typescript_5

```suggestion
    # the npm build step only runs typescript
```

I think keeping `typescript` is okay here.
