From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stalwart-mail: rename to stalwart; nixos/stalwart-mail: move to stalwart
Date: Sun, 01 Feb 2026 22:53:17 +0000
Message-ID: <481815.rc2752073714@nixpkgs.nixlore.dev>
In-Reply-To: <481815.rc2751961935@nixpkgs.nixlore.dev>
References: <481815@nixpkgs.nixlore.dev> <481815.rc2751961935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481815#discussion_r2752073714
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart.nix b/nixos/modules/services/mail/stalwart.nix
> @@ -170,7 +196,7 @@ in
>            KillSignal = "SIGINT";
>            Restart = "on-failure";
>            RestartSec = 5;
> -          SyslogIdentifier = "stalwart-mail";
> +          SyslogIdentifier = "stalwart";

I think this only changes how the logs appear in `journalctl`, but will keep it consistent with  rest of systemd file.

agreed and completed as part of https://github.com/NixOS/nixpkgs/pull/481815/commits/12c3b561df35251ba9c043d0ab34b4f4202babbf
