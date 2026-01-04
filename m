From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binwalk2,python3Packages.binwalk-full: init at 2.4.3
Date: Sun, 04 Jan 2026 02:21:40 +0000
Message-ID: <469982.c3707544819@nixpkgs.nixlore.dev>
In-Reply-To: <469982@nixpkgs.nixlore.dev>
References: <469982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469982#issuecomment-3707544819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although the binwalk v2 fork by OSPG is already EOL, many (including myself) are still using binwalk v2 instead of the Rust rewrite (v3), mostly due to binwalk v2 being able to recognize files that binwalk v3 still fails to recognize (especially in CTFs).

That the software is EOL is not great as that puts way more burden with updates of depending software on us as upstream is not catching up with it.

There is always the option to use binwalk from an older NixOS release.

> Also worth noting that the fork on OSPG warns that after EOL (tomorrow), the "repository may be archived or _**removed**_". If it gets removed, I have a fork (for archival) that I can switch it over to.

That is even worse and we do not want to rely on such personal rolled archived repos.
