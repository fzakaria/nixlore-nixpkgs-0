From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [26.05] flatpak: 1.16.6 -> 1.18.4
Date: Sun, 04 Oct 2026 21:05:43 +0000
Message-ID: <568216.r5408209617@nixpkgs.nixlore.dev>
In-Reply-To: <568216@nixpkgs.nixlore.dev>
References: <568216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568216#pullrequestreview-5408209617
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Rebuilt a large chunk of the dependencies and played a bit with Flatpak, it seems fine.

I think the bump from 1.16 to 1.18 is acceptable. There are has been some regressions with the security fixes so I'm not sure if it's a great a idea to bump to an unreleased commit of the 1.16.x branch.  
I checked the changelogs. I think the 2 changes that might have the most impact are https://github.com/flatpak/flatpak/pull/6308 and https://github.com/flatpak/flatpak/pull/5754. Both of which seems acceptable.  

To keep the maintenance of Flatpak sustainable for the remaining months of the 26.05 and to close the security holes, I'm going to merge this.

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
