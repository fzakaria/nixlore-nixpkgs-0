From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liberaforms: init at 4.8.1
Date: Fri, 27 Mar 2026 10:09:47 +0000
Message-ID: <502754.rc3000103500@nixpkgs.nixlore.dev>
In-Reply-To: <502754.patch.62aeff1b860f@nixpkgs.nixlore.dev>
References: <502754@nixpkgs.nixlore.dev> <502754.patch.62aeff1b860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502754#discussion_r3000103500
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liberaforms/package.nix b/pkgs/by-name/li/liberaforms/package.nix
> @@ -0,0 +1,269 @@
> [...]
> +
> +  meta = {
> +    description = "Ethical form software";
> +    homepage = "https://liberaforms.org";
> +    downloadPage = "https://codeberg.org/LiberaForms/server";
> +    license = lib.licenses.agpl3Plus;
> +    platforms = lib.platforms.all;
> +    # no mainProgram

Could we perhaps create a wrapper, like we do with Django projects?
