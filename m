From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ayugram-desktop: 7.0.9 -> 7.2.9
Date: Fri, 09 Oct 2026 09:43:15 +0000
Message-ID: <571310.c6078427040@nixpkgs.nixlore.dev>
In-Reply-To: <571310@nixpkgs.nixlore.dev>
References: <571310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571310#issuecomment-6078427040
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR fixes CVE-2026-107181 in AyuGram Desktop 7.0.9: https://nvd.nist.gov/vuln/detail/cve-2026-107181

- https://github.com/AyuGram/AyuGramDesktop/blob/v7.0.9/Telegram/SourceFiles/core/sandbox.cpp#L354-L356
- https://github.com/AyuGram/AyuGramDesktop/blob/v7.0.9/Telegram/SourceFiles/support/support_helper.cpp#L673-L751
