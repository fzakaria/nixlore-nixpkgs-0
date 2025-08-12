From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] [25.05] telegram-desktop: 5.13.1 -> 6.0.2, tdlib: 1.8.47 -> 1.8.52, update forks
Date: Tue, 12 Aug 2025 20:19:42 +0000
Message-ID: <433177.c3180900024@nixpkgs.nixlore.dev>
In-Reply-To: <433177@nixpkgs.nixlore.dev>
References: <433177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433177#issuecomment-3180900024
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> any reasons why we should do this? AyuGram is not _only_ a desktop application named AyuGram - there is a mobile `ayugram`, so `ayugram-desktop` looks better.

_we_ aren't doing anything. That's just happened under the hood after the bump. They decided that was the way to go for parity with MacOS and Windows binary names (even though the one from windows still isn't the same, since it ends in `.exe` 😅)

I am proposing to patch them back in this PR, so that the stable users will only notice the breaking change once 25.11 releases, as is documented in the release notes as of now.
