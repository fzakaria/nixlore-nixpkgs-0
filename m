From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] teleport_16: 16.5.13 -> 16.5.15; teleport_17: 17.5.4 -> 17.7.3; teleport_18: 18.1.1 -> 18.2.0
Date: Sat, 06 Sep 2025 12:23:36 +0000
Message-ID: <429196.c3262050447@nixpkgs.nixlore.dev>
In-Reply-To: <429196@nixpkgs.nixlore.dev>
References: <429196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429196#issuecomment-3262050447
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also discovered that a change to how rdpclient is built made it to 18.2.0/17.7.3/16.x, requiring an adjustment in `buildTeleport`. I'm preparing a PR for that and subsequent version bumps, it would be awesome if previous version bumps merged before that.
