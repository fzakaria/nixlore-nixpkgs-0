From: "kurogeek" <kurogeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-flags: init at 5.2.0
Date: Thu, 19 Mar 2026 06:39:45 +0000
Message-ID: <500984.rc2958153710@nixpkgs.nixlore.dev>
In-Reply-To: <500984.rc2954448805@nixpkgs.nixlore.dev>
References: <500984@nixpkgs.nixlore.dev> <500984.rc2954448805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500984#discussion_r2958153710
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-flags/default.nix b/pkgs/development/python-modules/django-flags/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  preCheck = ''
> +    export DJANGO_SETTINGS_MODULE=flags.tests.settings
> +  '';
> +
> +  pythonImportsCheck = [ "flags" ];
> +
> +  nativeCheckInputs = [
> +    (django-debug-toolbar.overrideAttrs (old: rec {

No need anymore, it seems like version `5.2.0` fixed that issue.
