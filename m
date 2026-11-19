From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plann: init at 1.3.0
Date: Thu, 19 Nov 2026 09:01:42 +0000
Message-ID: <589805.rc4626452529@nixpkgs.nixlore.dev>
In-Reply-To: <589805.rc4626383140@nixpkgs.nixlore.dev>
References: <589805@nixpkgs.nixlore.dev> <589805.rc4626383140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589805#discussion_r4626452529
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/plann.nix b/nixos/tests/plann.nix
> @@ -0,0 +1,43 @@
> [...]
> +    default:
> +      caldav_url: http://xandikos.local/xandikos/
> +      caldav_user: xandikos
> +      caldav_pass: snakeOilPassword
> +  '';
> +in
> +
> +pkgs.nixosTests.xandikos.extend {

The usages of `nixosTests.*extend` are few and there are no rules or conventions regarding where to put it, so this isn't important. What matters is that we focus on testing `plann` instead of writing a config for `xandikos` where one already exists.
