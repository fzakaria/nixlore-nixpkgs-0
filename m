From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] various: manual CPE assignments
Date: Thu, 01 Oct 2026 16:14:25 +0000
Message-ID: <568700.c5935528682@nixpkgs.nixlore.dev>
In-Reply-To: <568700@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700#issuecomment-5935528682
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LordGrimmauld yeah, that sounds likely. Is there any consensus on how one should proceed in such cases? My original idea was to avoid one PR per package because that felt a bit spammy.

Thinking about it a bit more, perhaps I should move the PRs touching generic compiler/interpreter packages (PHP, Java, Python etc.) to their own PR each because they are a tiny bit more complicated in their possible interactions (as in, they partly rely on weird wrangling of `meta`.
