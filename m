From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] php81: remove
Date: Fri, 03 Oct 2025 21:54:04 +0000
Message-ID: <448348.rc2403454915@nixpkgs.nixlore.dev>
In-Reply-To: <448348.patch.b95a14f2ee81@nixpkgs.nixlore.dev>
References: <448348@nixpkgs.nixlore.dev> <448348.patch.b95a14f2ee81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448348#discussion_r2403454915
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
> @@ -419,8 +419,8 @@ in
>        environment.LIMESURVEY_CONFIG = limesurveyConfig;
>        script = ''
>          # update or install the database as required
> -        ${pkgs.php81}/bin/php ${cfg.package}/share/limesurvey/application/commands/console.php updatedb || \
> -        ${pkgs.php81}/bin/php ${cfg.package}/share/limesurvey/application/commands/console.php install admin password admin admin@example.com verbose
> +        ${pkgs.php83}/bin/php ${cfg.package}/share/limesurvey/application/commands/console.php updatedb || \
> +        ${pkgs.php83}/bin/php ${cfg.package}/share/limesurvey/application/commands/console.php install admin password admin admin@example.com verbose

cc @lesuisse @mweinelt re. planning who should do limesurvey maintenance (as brought up in the infra channel).

I only did the bare-minimum here.
