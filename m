From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: 0.41.0-unstable-2026-07-06 -> 0.44.0
Date: Tue, 21 Jul 2026 16:22:51 +0000
Message-ID: <544140.c5036433407@nixpkgs.nixlore.dev>
In-Reply-To: <544140@nixpkgs.nixlore.dev>
References: <544140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544140#issuecomment-5036433407
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested.

Thanks, @vonfry!

> As commented in the original pr, I suggest to wait 0.45.0 release for another zig deps hash update to avoid creating new a pr. IMO, it may be release recently because of the rapid release period in the past.

I hear you. My personal preference would be to get 0.44.0 into nixpkgs ASAP followed by 0.45.0 whenever upstream decides to cut that release. The existing version of the package in nixpkgs is broken in some pretty substantial ways (e.g. creating a ghostel buffer fails outright if the included evil-ghostel mode is enabled). 

> By the way, it is a good idea to add original pr's author into co-auther in the commit.

Good call! Original PR author has been credited as a co-author in the most recent commit I pushed.
