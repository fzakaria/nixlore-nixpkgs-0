From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: remove refs to LLVM static libs that bloated closure
Date: Sun, 04 Oct 2026 10:50:46 +0000
Message-ID: <562660.c5979181419@nixpkgs.nixlore.dev>
In-Reply-To: <562660@nixpkgs.nixlore.dev>
References: <562660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562660#issuecomment-5979181419
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

swapping it to dynamic and eating the cost again is ok, don't want to block that, sorry. pkgsStatic.bcc as a simple end user option with no ref to llvm.lib would be good to keep working.

prior issues / PRs: 

- #164141
- #230616
- #178007
- #162607
- #229758
- #12085

here be dragons
