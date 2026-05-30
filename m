From: "username-generic" <username-generic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flightcore: init at 3.2.2
Date: Sat, 30 May 2026 11:26:23 +0000
Message-ID: <506992.c4582665941@nixpkgs.nixlore.dev>
In-Reply-To: <506992@nixpkgs.nixlore.dev>
References: <506992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506992#issuecomment-4582665941
X-GitHub-Login: username-generic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides the two comments, I have also addressed two (seemingly new) `makeDesktopItem` warnings.

Just to note, I am currently unable to build this package locally. It's failing to fetch a cargo crate due to a 403 error, but I'm sure the issue lies somewhere else, since I haven't touched any of its dependency hashes.

The CI builds have also just passed, so maybe it's a network issue on my end. Though curiously enough, downloading the failing crate manually via `wget <url>` fails for me, but  `wget --user-agent="Mozilla" <url>` doesn't.
