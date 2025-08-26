From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4brains: init at 1.1.0
Date: Tue, 26 Aug 2025 16:19:10 +0000
Message-ID: <436597.r3156391755@nixpkgs.nixlore.dev>
In-Reply-To: <436597@nixpkgs.nixlore.dev>
References: <436597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436597#pullrequestreview-3156391755
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good! If you could look at the couple additional comments. 
1. If you will publish patches on your fork then using `fetchpatch2` is better to reduce in-tree patches
2. Using `replaceVars` is better when you are substituting in patches and other files. You can chain it with `fetchpath2` as well.
