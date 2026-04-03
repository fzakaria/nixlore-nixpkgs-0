From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libldac-dec: fix decoder initialization failure
Date: Fri, 03 Apr 2026 00:02:23 +0000
Message-ID: <502690.c4181077034@nixpkgs.nixlore.dev>
In-Reply-To: <502690@nixpkgs.nixlore.dev>
References: <502690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502690#issuecomment-4181077034
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I looked into this more and it seems to me that this libldac-dec uses a lot of code from the **encoder**-only android sources but reformatted, tweaked and with the apache-2.0 copyright headers stripped. then it also has some unique code to make it decode instead. (don't feel like learning about LDAC this much to figure out how *sound* (heh) it is.)
I don't see any reference to a license in the repo, btw?

also, wikipedia claims that there is no open source decoder.
