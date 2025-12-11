From: "HeroGamers" <HeroGamers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binwalk2,python3Packages.binwalk-full: init at 2.4.3
Date: Thu, 11 Dec 2025 21:51:09 +0000
Message-ID: <469982.c3643930588@nixpkgs.nixlore.dev>
In-Reply-To: <469982@nixpkgs.nixlore.dev>
References: <469982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469982#issuecomment-3643930588
X-GitHub-Login: HeroGamers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some things I considered, but wasn't too sure about:
- If it should be named `binwalk_2` to not seem like an upgrade to the existing binwalk.
- Instead of linking the binary to `binwalk2`, rename/move it.
- Add an alias, `binwalk3`, to the current binwalk package for cases where both are installed (most people I know who use binwalk seem to first run binwalk v3 on files, followed by binwalk v2 if v3 doesn't return anything useful). This is what binwalk v3 is named on Kali: https://www.kali.org/tools/binwalk3/ (with binwalk v2.4.3 being `binwalk`).

Also worth noting that the fork on OSPG warns that after EOL (tomorrow), the "repository may be archived or ***removed***". If it gets removed, I have a fork (for archival) that I can switch it over to.
