From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] homepage-dashboard: 1.3.2 -> 1.4.6
Date: Mon, 04 Aug 2025 20:24:43 +0000
Message-ID: <430906.c3152261735@nixpkgs.nixlore.dev>
In-Reply-To: <430906@nixpkgs.nixlore.dev>
References: <430906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430906#issuecomment-3152261735
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a look, I'm stumped.

- it's not the systemd hardening, I removed all of that and the problem persisted
- I think the application is reading `settings.yaml`, if I remove `HOMEPAGE_CONFIG_DIR` then it writes a log message about missing settings
