From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocp: init at 3.5.0, ancient: init at 2.3.0
Date: Mon, 20 Jul 2026 12:36:35 +0000
Message-ID: <539709.rc3614303375@nixpkgs.nixlore.dev>
In-Reply-To: <539709.patch.c220c8709b9f@nixpkgs.nixlore.dev>
References: <539709@nixpkgs.nixlore.dev> <539709.patch.c220c8709b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539709#discussion_r3614303375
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

I don't particularly like this as it's rather confusing, maybe something like `withMidi`, or `withDefaultSoundfont`? Ideally, this would actually be overridable in such a way that you can pop any sound font into it, though maybe that's unnecessary, not sure how easy it is to set a sound font manually.
