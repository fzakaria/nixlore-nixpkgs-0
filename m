From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix/deprecate freeform type bad type
Date: Thu, 04 Sep 2025 10:14:30 +0000
Message-ID: <439189.c3252948212@nixpkgs.nixlore.dev>
In-Reply-To: <439189@nixpkgs.nixlore.dev>
References: <439189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439189#issuecomment-3252948212
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think i am a bit afraid of this PR could change the semantics of freeformType

Maybe we should reconsider a two step solution? enabling check for freeformType could introduce more hidden regressions.
These bad usages of freeformType are all over nixpkgs. 

Step 1 could be to just remove the `abort` in the magical either case for now.
Its less invasive to the merge behavior of freeformTypes
