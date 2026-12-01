From: "DmitrySkibitsky" <DmitrySkibitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifast: 0.17.2 -> 0.17.3
Date: Tue, 01 Dec 2026 20:11:10 +0000
Message-ID: <596178.c7324208187@nixpkgs.nixlore.dev>
In-Reply-To: <596178@nixpkgs.nixlore.dev>
References: <596178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596178#issuecomment-7324208187
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@afsc19 Hi, thanks for the update!

Context from an earlier discussion on this package:
- https://github.com/NixOS/nixpkgs/pull/579246#issuecomment-6426618284
- https://github.com/NixOS/nixpkgs/pull/579246#issuecomment-6447651468

In short: since this PR has the same title nixpkgs-update would use, it blocks the update bot (`r-ryantm`) from opening its own PR for 0.17.3
(see https://nixkeeper.com/?pkg=spotifast). As the package maintainer, 
I can merge the bot's PR myself via `@NixOS/nixpkgs-merge-bot merge`, but not this one, because that requires a PR opened or approved by a committer.

Would you mind closing this PR? 
The bot's next attempt is expected around Dec 2, so the update should land faster that way. 
For future plain version bumps of spotifast, it's usually quicker to let the bot handle them.
