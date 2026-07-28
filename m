From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.*: Make libraries for jcef plugin available
Date: Tue, 28 Jul 2026 15:38:27 +0000
Message-ID: <546636.c5106283406@nixpkgs.nixlore.dev>
In-Reply-To: <546636@nixpkgs.nixlore.dev>
References: <546636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546636#issuecomment-5106283406
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@baracoder 

I added a commit here to switch the IDEs to use jdk-no-jcef (binary only), can you pull that into this PR? I confirmed the IDEs still run and JCEF views work (I tested the Markdown renderer).
https://github.com/theCapypara/nixpkgs/commit/2052ffaa3a3925c0642b23129099645882417d63

I also confirmed with ldd that all the buildInputs you added are actually needed.
