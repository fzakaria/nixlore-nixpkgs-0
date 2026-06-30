From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otpclient: 4.2.0 -> 5.1.1; libcotp: 3.1.1 -> 4.1.0
Date: Tue, 30 Jun 2026 20:20:43 +0000
Message-ID: <514497.c4847597851@nixpkgs.nixlore.dev>
In-Reply-To: <514497@nixpkgs.nixlore.dev>
References: <514497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514497#issuecomment-4847597851
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is this a pre-existing issue or is it new in this bump?

New in the bump, but oddly I don't get the issue in the Flatpak version of otpclient.

Speaking of which.. @kybe236 We should probably target [v5.1.1](https://github.com/paolostivanin/OTPClient/releases/tag/v5.1.1) https://github.com/paolostivanin/OTPClient/compare/v5.0.6...v5.1.1

More security fixes but they did migrate to a new database version that's incompatible to the old version once migrated; so probably a warning is in order for this
