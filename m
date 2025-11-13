From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jaero: init at 1.0.4.14-unstable-2023-11-21
Date: Thu, 13 Nov 2025 16:25:37 +0000
Message-ID: <460681.rc2524120243@nixpkgs.nixlore.dev>
In-Reply-To: <460681.patch.25bd02d0f66e@nixpkgs.nixlore.dev>
References: <460681@nixpkgs.nixlore.dev> <460681.patch.25bd02d0f66e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460681#discussion_r2524120243
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jaero/package.nix b/pkgs/by-name/ja/jaero/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +      --replace-fail "/usr" "${placeholder "out"}"
> +      cat >> JAERO.pro <<"EOF"
> +        LIBS += -L${qmqtt}/lib -lqmqtt
> +      EOF
> +  '';
> +
> +  buildInputs = [
> +    qmqtt.dev

```suggestion
    qmqtt
```
`mkDerivation` can figure out necessary outputs
