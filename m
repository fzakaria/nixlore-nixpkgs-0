From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uptime-kuma: 1.23.16 -> 2.0.2
Date: Mon, 24 Nov 2025 22:16:44 +0000
Message-ID: <455928.c3572947506@nixpkgs.nixlore.dev>
In-Reply-To: <455928@nixpkgs.nixlore.dev>
References: <455928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455928#issuecomment-3572947506
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, personally I have successfully migrated to version 2 without SQL errors. So IMO, let's update the package simply, I'll wait *after* branch-off to merge the PR, we'll give it a few weeks to see if the DB migration causes issues for people running `unstable`. If no issues are reported, then I'll backport it to stable (I think backporting in that instance is alright since it also fixes security issues).

Can you also please add an entry to the manual (26.05 for now) linking the issue in case of problems when upgrading?
