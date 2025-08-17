From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at-spi2-core: fix systemdLibs dependency
Date: Sun, 17 Aug 2025 22:13:52 +0000
Message-ID: <433749.c3194686081@nixpkgs.nixlore.dev>
In-Reply-To: <433749@nixpkgs.nixlore.dev>
References: <433749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433749#issuecomment-3194686081
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, if it is OK to merge over red, it is not OK to have this failure red…

GitHub consistently calls this failure «cancelled», and the workflow checks for «cancelled» separately from «failed». Is it likely that GitHub actually reports «failed» to the workflow here? If not, is there any case where «cancelled» should be red failure and not some kind of neutral/skipped/cancelled (whatever can be actually set)?
