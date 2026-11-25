From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-26.11] nixos/phpfpm: more aggressive hardening
Date: Wed, 25 Nov 2026 17:52:21 +0000
Message-ID: <592746.c7170117327@nixpkgs.nixlore.dev>
In-Reply-To: <592746@nixpkgs.nixlore.dev>
References: <592746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592746#issuecomment-7170117327
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be useful if there was an easy kill switch for the hardening in case it *does* break something. I assume we don't really have much data on potential impact of this as it's a quite recent change.
