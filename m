From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: update settings example
Date: Tue, 09 Dec 2025 15:16:45 +0000
Message-ID: <467564.rc2603103146@nixpkgs.nixlore.dev>
In-Reply-To: <467564.rc2586389793@nixpkgs.nixlore.dev>
References: <467564@nixpkgs.nixlore.dev> <467564.rc2586389793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467564#discussion_r2603103146
X-GitHub-Login: emilylange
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

Thank you for responding.

I am nonetheless uneasy that our example suggests the use of `sendmail`, given we don't test it and some implementations are known to fail due to our sandboxing. But I agree with the premise that `MAILER_TYPE` is deprecated and shouldn't be used.
