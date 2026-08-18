From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] romm: init at 5.1.0; nixos/romm: init
Date: Tue, 18 Aug 2026 15:47:48 +0000
Message-ID: <547607.c5330628345@nixpkgs.nixlore.dev>
In-Reply-To: <547607@nixpkgs.nixlore.dev>
References: <547607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547607#issuecomment-5330628345
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah we shouldn't really commit the screenscraper creds.
Yeah it's weird, it should probably only take a Dev ID

Docs on the rommapp side & also nixpkgs side would be good.

Does it break romm completely or just breaks that one feature?

We could have a pre-start where we check the env for `SCREENSCRAPER_USER` and if that's set then we check `SCREENSCRAPER_DEV_ID` and `SCREENSCRAPER_DEV_PASSWORD` are set to something or error out.
