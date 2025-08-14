From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] matrix-alertmanager: 0.8.0 -> 0.9.0
Date: Thu, 14 Aug 2025 10:30:07 +0000
Message-ID: <433623.c3187951532@nixpkgs.nixlore.dev>
In-Reply-To: <433623@nixpkgs.nixlore.dev>
References: <433623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433623#issuecomment-3187951532
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I requested this backport because 0.9.0 contains a [security fix](https://github.com/jaywink/matrix-alertmanager/blob/master/CHANGELOG.md#090---2025-08-03) for an easily triggerable DoS.
