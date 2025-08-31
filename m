From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: disable audit when cross-compiling from darwin
Date: Sun, 31 Aug 2025 09:37:53 +0000
Message-ID: <438635.r3171532814@nixpkgs.nixlore.dev>
In-Reply-To: <438635@nixpkgs.nixlore.dev>
References: <438635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438635#pullrequestreview-3171532814
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I am poking at making a cross audit work, there is some tricks one can pull. But its not super clear whether it is even possible, even with `__has_include` + `#define`. In the meantime, blocking this via `availableOn buildPlatform` looks reasonable enough, thanks

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
