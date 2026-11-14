From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: set SYSTEMD_LOCALE_DIRECTORY to /run/current-system/sw/lib/locale
Date: Sat, 14 Nov 2026 19:36:33 +0000
Message-ID: <588148.c6883104176@nixpkgs.nixlore.dev>
In-Reply-To: <588148@nixpkgs.nixlore.dev>
References: <588148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588148#issuecomment-6883104176
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or we just set `environment.sessionVariables.SYSTEMD_LOCALE_DIRECTORY = ...;` and then don't need a systemd patch, or convince upstream to introduce a knob to define this fallback path during build time or something. Some people are working on getting rid of systemd patches (https://github.com/NixOS/nixpkgs/issues/588151) and would be quite unhappy about introducing more patches here
