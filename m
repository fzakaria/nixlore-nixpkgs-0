From: "BlaiZephyr" <BlaiZephyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taterclient-ddnet: Fixed CMake macros values
Date: Mon, 13 Oct 2025 01:54:17 +0000
Message-ID: <451518.r3329818489@nixpkgs.nixlore.dev>
In-Reply-To: <451518@nixpkgs.nixlore.dev>
References: <451518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451518#pullrequestreview-3329818489
X-GitHub-Login: BlaiZephyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

the patch is needed because game-servers in our community automatically ban clients that send a faulty __TIME__ and __DATE__. without this change it defaulted to `tater 10.6.0 built on Jan  1 1980, 00:00:00`.

Reviewed-by: BlaiZephyr <BlaiZephyr@users.noreply.github.com>
