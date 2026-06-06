From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.fugit2-nvim: add gpgme as runtimeDeps
Date: Sat, 06 Jun 2026 10:17:50 +0000
Message-ID: <528513.c4638228323@nixpkgs.nixlore.dev>
In-Reply-To: <528513@nixpkgs.nixlore.dev>
References: <528513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528513#issuecomment-4638228323
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Got the problem, it was the changes proposed here by Perchun ([(earlier comment)](https://github.com/NixOS/nixpkgs/pull/528513#discussion_r3366959141)) (I don't know if it is his proposed change that caused the problem or me missunderstanding it ;) ). We need to keep two substituteInPlace as they don't patch the same file.
> 
> I'm not very accustomed with substituteInPlace, there might be a cleaner way to do this, but deleting the second substituteInPlace isn't one of them.

Oh, sorry, I didn't notice that they don't touch the same file
