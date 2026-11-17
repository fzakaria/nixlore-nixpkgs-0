From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liberaforms: init at 4.11.2; init NixOS module and test
Date: Tue, 17 Nov 2026 07:40:04 +0000
Message-ID: <568938.rc4596652122@nixpkgs.nixlore.dev>
In-Reply-To: <568938.patch.107849d55e2c@nixpkgs.nixlore.dev>
References: <568938@nixpkgs.nixlore.dev> <568938.patch.107849d55e2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568938#discussion_r4596652122
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liberaforms/package.nix b/pkgs/by-name/li/liberaforms/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Ethical form software";
> +    homepage = "https://liberaforms.org";
> +    donationPage = "https://opencollective.com/liberaforms";
> +    downloadPage = "https://codeberg.org/LiberaForms/server/tags";
> +    changelog = "https://codeberg.org/LiberaForms/server/releases/tag/v${finalAttrs.src.rev}";

```suggestion
    changelog = "https://codeberg.org/LiberaForms/server/releases/tag/v${finalAttrs.src.tag}";
```
