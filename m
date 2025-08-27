From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lsprotocol: split 2023/2025 and use 2023 by default
Date: Wed, 27 Aug 2025 08:22:15 +0000
Message-ID: <437306.c3227260169@nixpkgs.nixlore.dev>
In-Reply-To: <437306@nixpkgs.nixlore.dev>
References: <437306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437306#issuecomment-3227260169
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was this perhaps a mistake, or is this standard policy?

This "bulk update" PR updates hundreds of packages, changes hundreds of files and causes thousands of rebuilds.
It would be absolutely unrealistic to expect fixing everything in one go. It's already a massive amount of work done by @mweinelt to conduct these maintenance tasks.
It is unfortunate, but the expected outcome is to merge such PRs nonetheless and fix the rest after the fact.
