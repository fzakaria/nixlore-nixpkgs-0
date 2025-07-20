From: "ananthb" <ananthb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scraparr: Init at 2.2.2
Date: Sun, 20 Jul 2025 19:48:20 +0000
Message-ID: <426115.c3094732888@nixpkgs.nixlore.dev>
In-Reply-To: <426115@nixpkgs.nixlore.dev>
References: <426115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426115#issuecomment-3094732888
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt scraparr needs just one instance to scrape multiple arr servers. That seemed attractive to me, but I'd rather have multiple smaller Go programs running over one large Python one.
 
I'm going to close the PR in favour of exportarr.
