From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feedo: init at 1.1.31
Date: Mon, 16 Mar 2026 23:29:50 +0000
Message-ID: <498901.rc2943550216@nixpkgs.nixlore.dev>
In-Reply-To: <498901.patch.cf48a0997316@nixpkgs.nixlore.dev>
References: <498901@nixpkgs.nixlore.dev> <498901.patch.cf48a0997316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498901#discussion_r2943550216
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feedo/package.nix b/pkgs/by-name/fe/feedo/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';
> +
> +  meta = {
> +    description = "A terminal RSS Reader";
> +    homepage = "https://github.com/ricardodantas/feedo";
> +    license = lib.licenses.mit;

License was changed to GPL3+: https://github.com/ricardodantas/feedo/commit/d0e844e7480140216baf58f0af19b164961dd334

```suggestion
    license = lib.licenses.gpl3Plus;
```
