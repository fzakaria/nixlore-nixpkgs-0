From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Steam updates at startup, "Could not start dynamically linked executable" when starting game
Date: Sat, 13 Sep 2025 09:02:03 +0000
Message-ID: <442573.c3287861618@nixpkgs.nixlore.dev>
In-Reply-To: <442573@nixpkgs.nixlore.dev>
References: <442573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442573#issuecomment-3287861618
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then it is likely an issue with the game not being built correctly for the Steam Runtime. You can run Steam from a terminal and check stderr for which libraries it may be missing.
