From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.advanced-browser: init at 4.4
Date: Sun, 28 Dec 2025 22:45:21 +0000
Message-ID: <474888.rc2649973230@nixpkgs.nixlore.dev>
In-Reply-To: <474888.patch.e11d2dec4b89@nixpkgs.nixlore.dev>
References: <474888@nixpkgs.nixlore.dev> <474888.patch.e11d2dec4b89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474888#discussion_r2649973230
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/advanced-browser/default.nix b/pkgs/by-name/an/anki/addons/advanced-browser/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +  meta = {
> +    description = "Advanced Browser is an Anki add-on that adds more features to the browser. It allows you to add a variety of new, sortable columns to the card browser.";
> +    longDescription = ''
> +      A general overview of the functionality can be found [here](https://ankiweb.net/shared/info/874215009).
> +      The options to configure this add-on can be found [here](https://github.com/AnKing-VIP/advanced-browser/blob/v${finalAttrs.version}/advancedbrowser/config.md).
> +    '';
> +    homepage = "https://ankiweb.net/shared/info/874215009";

```suggestion
    homepage = "https://ankiweb.net/shared/info/874215009";
    downloadPage = "https://github.com/AnKing-VIP/advanced-browser";
```
