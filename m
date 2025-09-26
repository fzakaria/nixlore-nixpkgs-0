From: "DannyDannyDanny" <DannyDannyDanny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] love: modernize build system and fix darwin runtime issues
Date: Fri, 26 Sep 2025 12:39:04 +0000
Message-ID: <446288.c3338539304@nixpkgs.nixlore.dev>
In-Reply-To: <446288@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288#issuecomment-3338539304
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c The fix introduced in #444969 was a false positive. I could get `love --version` to run fine. But as soon I started an actual love program, it would segfault. This time I made sure to test an actual program. Could you review this PR?

P.S. LMK if I should make an issue regarding improving testing. Maybe I can pick that up later in the weekend :eyes:
