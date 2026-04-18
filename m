From: "yuzeguitarist" <yuzeguitarist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deck-app: init at 1.4.5
Date: Sat, 18 Apr 2026 07:03:22 +0000
Message-ID: <505988.rc3104761974@nixpkgs.nixlore.dev>
In-Reply-To: <505988.patch.52af425964c6@nixpkgs.nixlore.dev>
References: <505988@nixpkgs.nixlore.dev> <505988.patch.52af425964c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505988#discussion_r3104761974
X-GitHub-Login: yuzeguitarist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deck-app/package.nix b/pkgs/by-name/de/deck-app/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "deck-app";
> +  version = "1.4.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/yuzeguitarist/Deck/releases/download/v${finalAttrs.version}/Deck.dmg";
> +    hash = "sha256-AH09gOyUMP+jblUY5R5QPyulpbXqMcR9crqRVxD7+3o=";

```suggestion
    hash = "sha256-+xhxS/YfIFyTaSs6ZZEs9W1v/yvpfEYRMRlBQ2mxWus=";
```
