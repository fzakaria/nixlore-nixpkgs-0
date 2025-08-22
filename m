From: "guttermonk" <guttermonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yaziPlugins.recycle-bin: init at 1.0.0
Date: Fri, 22 Aug 2025 01:44:25 +0000
Message-ID: <435142.rc2292507710@nixpkgs.nixlore.dev>
In-Reply-To: <435142.rc2286829230@nixpkgs.nixlore.dev>
References: <435142@nixpkgs.nixlore.dev> <435142.rc2286829230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435142#discussion_r2292507710
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix b/pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    hash = "sha256-1z92wbadcnljj019b1r89l38zyd0nnpm22m269502drbj65grlkz";
> +  };
> +
> +  meta = {
> +    description = "A Recycle Bin for Yazi with browse, restore, and cleanup capabilities";
> +    homepage = "https://github.com/uhs-robert/recycle-bin.yazi";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ];

Thank you for the feedback, and I appreciate your time. I've read through all the docs and made all of the requested changes. I've also added myself to the maintainers list. Please let me know if I missed anything.
