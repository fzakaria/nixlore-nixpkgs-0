From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpe-ltfs: drop
Date: Tue, 18 Aug 2026 14:12:16 +0000
Message-ID: <553788.c5329407366@nixpkgs.nixlore.dev>
In-Reply-To: <553788@nixpkgs.nixlore.dev>
References: <553788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553788#issuecomment-5329407366
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem with dropping this package is that you will make unreadable the data that users will have written with it.
> 
> 
> 
> I'm not quite sure how to ensure continued access in the face of this.  Let me dig for a day or two.

Existing users would have to pull an older version of nixpkgs, or I guess the mirror can be forked and a package flake be added there. With the fork if the output matches, you can even pull from cache.
