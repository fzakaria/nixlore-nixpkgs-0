From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liberaforms: init at 4.9.2
Date: Wed, 17 Jun 2026 19:46:27 +0000
Message-ID: <532395.rc3431003721@nixpkgs.nixlore.dev>
In-Reply-To: <532395.patch.9f1db72eb26b@nixpkgs.nixlore.dev>
References: <532395@nixpkgs.nixlore.dev> <532395.patch.9f1db72eb26b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532395#discussion_r3431003721
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liberaforms/package.nix b/pkgs/by-name/li/liberaforms/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Ethical form software";
> +    homepage = "https://liberaforms.org";
> +    donationPage = "https://opencollective.com/liberaforms";
> +    downloadPage = "https://codeberg.org/LiberaForms/server/tags";
> +    changelog = "https://codeberg.org/LiberaForms/server/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://codeberg.org/LiberaForms/server/releases/tag/${finalAttrs.src.tag}";
```
