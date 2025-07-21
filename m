From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/stalwart: split config into separate file
Date: Mon, 21 Jul 2025 06:40:56 +0000
Message-ID: <427050.c3095436039@nixpkgs.nixlore.dev>
In-Reply-To: <427050@nixpkgs.nixlore.dev>
References: <427050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427050#issuecomment-3095436039
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure? This opens you up to surprise changes that break your test, and it makes your test in `ngipkgs` a bit harder to understand, as your reader will have to go and look up what the test setup actually is. And I hope they don't just skim past it.
By copying you also make it easier to tune the file to your needs.
