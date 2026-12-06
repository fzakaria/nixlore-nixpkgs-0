From: "dstremur" <dstremur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg_25_experimental: init at 2.5.24
Date: Sun, 06 Dec 2026 14:03:34 +0000
Message-ID: <515601.c7458670600@nixpkgs.nixlore.dev>
In-Reply-To: <515601@nixpkgs.nixlore.dev>
References: <515601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515601#issuecomment-7458670600
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the pinentry fix, the default keyservers and explicit configuration variables from #597475.
Also changed the longdescription. 

@stigtsp Is there anything else you would like to consider?

Given the amount of community interest in this package, I strongly believe should get this merged as soon as possible.

My preference would be to merge it now with the current pinned FreePG revision and update the patches once the official GnuPG 2.5.24 patch set is tagged. 
The _experimental suffix makes the status of this package clear to users, and we can make further adjustments as the FreePG patches mature.
