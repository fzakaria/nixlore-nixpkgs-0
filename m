From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zeroconf: 0.149.16 -> 0.150.0
Date: Sat, 04 Jul 2026 12:40:46 +0000
Message-ID: <537395.c4882033144@nixpkgs.nixlore.dev>
In-Reply-To: <537395@nixpkgs.nixlore.dev>
References: <537395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537395#issuecomment-4882033144
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Targeting master even though the rebuild count is high since prior zeroconf version bumps also went through master.

Together with home-assistant, which causes most of these rebuilds. We generally want to coalesce these rebuilds for master.
