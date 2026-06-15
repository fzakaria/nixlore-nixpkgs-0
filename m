From: "OldUser101" <OldUser101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdparanoia-iii: fix build on darwin, add maintainer `olduser101`
Date: Mon, 15 Jun 2026 21:31:43 +0000
Message-ID: <519402.c4712621008@nixpkgs.nixlore.dev>
In-Reply-To: <519402@nixpkgs.nixlore.dev>
References: <519402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519402#issuecomment-4712621008
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhelmot 

I see your point here, however I don't believe your solution would work here. I may have phrased the PR description badly, but to clarify, the FreeBSD patches cannot apply over the Darwin patches. I've only removed the Linux guard patch here since I disabled the FreeBSD-specific patches on Linux. 

A potential solution here could be to only disable the FreeBSD patches on Darwin, since that is the only time they actually conflict. This should make it more obvious if they fail to apply in the future.
