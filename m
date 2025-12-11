From: "tbaumann" <tbaumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: liquidtux depends on python
Date: Thu, 11 Dec 2025 08:42:51 +0000
Message-ID: <469634.c3640848870@nixpkgs.nixlore.dev>
In-Reply-To: <469634@nixpkgs.nixlore.dev>
References: <469634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469634#issuecomment-3640848870
X-GitHub-Login: tbaumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great analysis @dotlambda. I guess that means my fix isn't helpful for the problem at large. Adding to moduleBuildDependencies sounds clean to me, especially since it's version dependent.
