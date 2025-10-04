From: "eetwas" <eetwas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jami: 20250718.0 -> 20251003.0
Date: Sat, 04 Oct 2025 18:02:57 +0000
Message-ID: <447690.c3368450057@nixpkgs.nixlore.dev>
In-Reply-To: <447690@nixpkgs.nixlore.dev>
References: <447690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447690#issuecomment-3368450057
X-GitHub-Login: eetwas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates jami to the newest available release.

I updated pjsip and dhtnet, too, missed that the first time around, my bad.
The new dhtnet version requires an updated opendht, for which I already created an update pr together with the original pr of this (see #447597).

I can split apart the dependency updates and main jami update into different commits, but refrained from it so far, due to the dependency updates being directly linked to the main jami update.
