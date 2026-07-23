From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastmail-desktop: 1.4.0 -> 1.7.0 (linux), 1.7.1 (darwin)
Date: Thu, 23 Jul 2026 08:55:33 +0000
Message-ID: <544808.c5056386201@nixpkgs.nixlore.dev>
In-Reply-To: <544808@nixpkgs.nixlore.dev>
References: <544808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544808#issuecomment-5056386201
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed the same segfaults when I tested a similar change locally. I'm not very familiar with this package, and unfortunately I couldn't find any details beyond "Updated third party dependencies" in the Flathub changelog.

Did you try pinning the Electron version or looking into the updated dependencies? In the meantime, if this PR isn't a draft, we should probably mark it as broken for Linux.
