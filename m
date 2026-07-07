From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] matrix-tuwunel: 1.7.1 -> 1.8.0
Date: Tue, 07 Jul 2026 15:13:03 +0000
Message-ID: <539289.c4905339530@nixpkgs.nixlore.dev>
In-Reply-To: <539289@nixpkgs.nixlore.dev>
References: <539289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539289#issuecomment-4905339530
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The big question here is if it's fine to backport the 1.7→1.8 version bump to 26.05.  **I think the answer is yes** because:

- This version bump falls under the "Minor versions with new functionality, but no breaking changes" category, and
- Tuwunel has no LTS release that bug fixes are backported to.  During the 25.11 cycle, we had two security version bumps (#473143 and #498800), and so it's not unlikely we'll have some during the 26.05 cycle.  I'd rather make users go through incremental updates than surprise them with a 1.7→1.10 update for security reasons.
