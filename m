From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: Broken EAP-TLS though wpa_supplicant
Date: Tue, 27 Jan 2026 09:30:00 +0000
Message-ID: <480355.c3804094802@nixpkgs.nixlore.dev>
In-Reply-To: <480355@nixpkgs.nixlore.dev>
References: <480355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-3804094802
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should be safe to do by default, I'll make a PR to fix it.

This is insufficient for a fix. Device accesses are also broken. I haven't gotten this to work yet.

> I would still try not to revert it, unless we find some usecase that is impossible to fix with the current hardening settings.

The thing is that not everyone will even tell you about their breakage.

> I know it's not fair, but sadly the only way to get some feedback for NixOS changes, as of lately, is to cause a breakage.

At least make it possible to disable it, as of now I am blocked from upgrading the OS until I find potentially many hours to debug this all the way. Due to the nature of NixOS this actually makes my system *less* secure, as I am blocked from receiving security updates to other components.
