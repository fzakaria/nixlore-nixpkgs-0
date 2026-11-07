From: "gabrielzschmitz" <gabrielzschmitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tomato-c: 0-unstable-2025-11-11 -> 1.2.2
Date: Sat, 07 Nov 2026 15:06:05 +0000
Message-ID: <583702.c6708693915@nixpkgs.nixlore.dev>
In-Reply-To: <583702@nixpkgs.nixlore.dev>
References: <583702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583702#issuecomment-6708693915
X-GitHub-Login: gabrielzschmitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm really sorry. I wasn't aware that you were the current maintainer, and since there hadn't been any updates since 2024, I assumed the package was no longer actively maintained. I also wasn't aware that there was already an open PR for the rewrite. My apologies for overlooking that.

If you could add me as a maintainer, I'd be very grateful. I'd be happy to help maintain the package going forward.

Regarding Miniaudio and macOS, I only removed macOS support because I don't have access to a Mac to properly test the package, and therefore couldn't confidently maintain support for it. I know Tomato.C itself compiles and runs on macOS (at least on Github Actions), but I'm not sure whether everything works correctly within the Nix packaging environment. I didn't want to claim support for a platform I couldn't test.
