From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liberaforms: init at 4.9.2
Date: Sat, 20 Jun 2026 08:03:55 +0000
Message-ID: <532395.rc3445665606@nixpkgs.nixlore.dev>
In-Reply-To: <532395.rc3431003721@nixpkgs.nixlore.dev>
References: <532395@nixpkgs.nixlore.dev> <532395.rc3431003721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532395#discussion_r3445665606
X-GitHub-Login: Prince213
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

Users might want to override `src` to use specific revisions, which can break the evaluation of this attribute.
