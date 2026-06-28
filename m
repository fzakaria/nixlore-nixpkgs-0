From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdrive: init at 4.0.4
Date: Sun, 28 Jun 2026 15:06:11 +0000
Message-ID: <536261.c4826495779@nixpkgs.nixlore.dev>
In-Reply-To: <536261@nixpkgs.nixlore.dev>
References: <536261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536261#issuecomment-4826495779
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have this doublon in my 3.8.5 derivation

This is runtime, it doesn't have anything to do with the derivation (not directly though).

Do you mean that you don't have this behaviour at all when installing kDrive through your version of the derivation? If yes, maybe this would mean that the desktop file part that's missing from my version was important in the end, as I see you didn't add it back in the current version of the derivation.
