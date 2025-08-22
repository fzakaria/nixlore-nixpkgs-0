From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsi686Linux.bmake`
Date: Fri, 22 Aug 2025 00:26:22 +0000
Message-ID: <430002.c3212558017@nixpkgs.nixlore.dev>
In-Reply-To: <430002@nixpkgs.nixlore.dev>
References: <430002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430002#issuecomment-3212558017
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected this issue. It looks like db00521fb5fd08d325fe20b9cb54f336f38190b3 was the commit that introduced this problem.
