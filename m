From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zulu25: init at 25.0.0
Date: Wed, 17 Sep 2025 16:13:11 +0000
Message-ID: <443517.c3303697455@nixpkgs.nixlore.dev>
In-Reply-To: <443517@nixpkgs.nixlore.dev>
References: <443517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443517#issuecomment-3303697455
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mentioned this in the previous (zulu25 EA) PR. I'm not sure I know the best way to fix it. I asked for help in the "NixOS JVM" Matrix room.

There was a similar issue with a Gradle PR I made which was merged anyway and then fixed with https://github.com/NixOS/nixpkgs/pull/436358. Would that be the right approach?

Or should we try to move Zulu to `pkgs/by-name`?
