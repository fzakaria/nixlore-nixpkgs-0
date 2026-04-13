From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdlog: init at 1.10.0
Date: Mon, 13 Apr 2026 05:20:44 +0000
Message-ID: <502829.rc3070998929@nixpkgs.nixlore.dev>
In-Reply-To: <502829.patch.b33dd9860403@nixpkgs.nixlore.dev>
References: <502829@nixpkgs.nixlore.dev> <502829.patch.b33dd9860403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502829#discussion_r3070998929
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerdlog/package.nix b/pkgs/by-name/ne/nerdlog/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  passthru = {
> +    tests.version = testers.testVersion { package = nerdlog; };
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    changelog = "https://github.com/dimonomid/nerdlog/releases/tag/${finalAttrs.src.tag}";

Nitpick.  I would add `longDescription` as well:

> Nerdlog is a fast, remote-first, multi-host TUI log viewer with timeline histogram and no central server. Loosely inspired by Graylog/Kibana, but without the bloat. Pretty much no setup needed, either.
