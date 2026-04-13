From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-numismat: init at 1.10.5
Date: Mon, 13 Apr 2026 19:31:52 +0000
Message-ID: <509322.rc3075337577@nixpkgs.nixlore.dev>
In-Reply-To: <509322.patch.00169cac3417@nixpkgs.nixlore.dev>
References: <509322@nixpkgs.nixlore.dev> <509322.patch.00169cac3417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509322#discussion_r3075337577
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-numismat/package.nix b/pkgs/by-name/op/open-numismat/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "OpenNumismat"
> +  ];
> +
> +  meta = {
> +    description = "OpenNumismat, is intended primarily for registering a collection of coins. But it is also suitable for other types of collectibles - stamps, postcards, badges and more exotic things";
> +    homepage = "https://opennumismat.github.io";

```suggestion
    homepage = "https://opennumismat.github.io";
    changelog = "https://opennumismat.github.io/open-numismat/history.html";
```

I don’t know if it makes sense/is necessary to add this but on GitHub I couldn’t find a changelog so it might be useful.
Someone else has probably more experience and can tell you/us.
