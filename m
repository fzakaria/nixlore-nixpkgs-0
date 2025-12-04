From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: update settings example
Date: Thu, 04 Dec 2025 18:03:18 +0000
Message-ID: <467564.rc2590066746@nixpkgs.nixlore.dev>
In-Reply-To: <467564.rc2586389793@nixpkgs.nixlore.dev>
References: <467564@nixpkgs.nixlore.dev> <467564.rc2586389793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467564#discussion_r2590066746
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
> @@ -340,7 +340,7 @@ in
>              };
>              mailer = {
>                ENABLED = true;
> -              MAILER_TYPE = "sendmail";
> +              PROTOCOL = "sendmail";
>                FROM = "do-not-reply@example.org";
>                SENDMAIL_PATH = "''${pkgs.system-sendmail}/bin/sendmail";
>              };

My setup (protonmail-bridge + msmtp) seems to work without the adjustments made in the PR mentioned. Thus, I would argue this is a supported feature.
