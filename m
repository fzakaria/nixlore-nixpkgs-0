From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grocy: 4.5.0 -> 4.6.0
Date: Tue, 10 Mar 2026 01:32:39 +0000
Message-ID: <497612.rc2908788761@nixpkgs.nixlore.dev>
In-Reply-To: <497612.rc2908599335@nixpkgs.nixlore.dev>
References: <497612@nixpkgs.nixlore.dev> <497612.rc2908599335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497612#discussion_r2908788761
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grocy.nix b/nixos/modules/services/web-apps/grocy.nix
> @@ -129,6 +177,8 @@ in
>        Setting('CURRENCY', '${cfg.settings.currency}');
>        Setting('CALENDAR_FIRST_DAY_OF_WEEK', '${toString cfg.settings.calendar.firstDayOfWeek}');
>        Setting('CALENDAR_SHOW_WEEK_OF_YEAR', ${boolToString cfg.settings.calendar.showWeekNumber});
> +      Setting('ENTRY_PAGE', '${cfg.settings.entryPage}');
> +      ${cfg.settings.extraConfig}

Yeah sorry started updating earlier but had to step away, forgot to mark as WIP as I hadn't tested it yet, running final test now.
