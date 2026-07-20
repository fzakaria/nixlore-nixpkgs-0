From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocp: init at 3.5.0, ancient: init at 2.3.0
Date: Mon, 20 Jul 2026 15:51:45 +0000
Message-ID: <539709.rc3615611044@nixpkgs.nixlore.dev>
In-Reply-To: <539709.rc3614303375@nixpkgs.nixlore.dev>
References: <539709@nixpkgs.nixlore.dev> <539709.rc3614303375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539709#discussion_r3615611044
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocp/package.nix b/pkgs/by-name/oc/ocp/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +  cjson,
> +  alsa-lib,
> +  ancient,
> +  unifont,
> +  unifont-csur,
> +  unifont_upper,
> +
> +  withTimidityConf ? true,

I feel like there is a way, maybe involving symlinks, but yeah, this works and if it's easy to change in the program itself, let's just leave it.
