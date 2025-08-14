From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "tiled: 1.11.2 -> 1.11.90", disable auto update
Date: Thu, 14 Aug 2025 08:09:32 +0000
Message-ID: <433572.c3187397771@nixpkgs.nixlore.dev>
In-Reply-To: <433572@nixpkgs.nixlore.dev>
References: <433572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433572#issuecomment-3187397771
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How are we going to prevent this from happening again?

Ideally the package maintainer catches the version and acts accordingly, but this particular situation is a weird case of upstream using version numbers in a completely weird way, causing issues. Maybe the bot can compare the date when the version tag was released as a safety feature?
