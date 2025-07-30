From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.configHook: prevent hard linking on file systems without clone support
Date: Wed, 30 Jul 2025 10:09:58 +0000
Message-ID: <429554.c3135664094@nixpkgs.nixlore.dev>
In-Reply-To: <429554@nixpkgs.nixlore.dev>
References: <429554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429554#issuecomment-3135664094
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I guess I have been working too little with hard links even considering this to be the issue. But with all the data now gathered it all makes sense.

Yes, I was running `nixpkgs-review`, but ran out of disk space. I have cleaned up and will do another attempt. Will run it both on an btrfs system and ext4.
