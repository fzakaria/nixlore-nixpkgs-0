From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fluffychat: 2.9.4 -> 2.11.1
Date: Thu, 29 Oct 2026 00:45:28 +0000
Message-ID: <575985.c6484688566@nixpkgs.nixlore.dev>
In-Reply-To: <575985@nixpkgs.nixlore.dev>
References: <575985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575985#issuecomment-6484688566
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, this took a few tries and the kazumi case was a little harder to understand[^1] and i somehow lost some of the new (=in master) fluffychat changes while trying to resolve the conflict. if you have anything else, let's hear it, otherwise let's merge it before krille-chan releases a new version ;)

[^1]: it uses a _fork_ of the `media_kit` used by everyone else, but it's still called `media_kit`, and that fork removed some of the dynamic lib logic we were patching.
