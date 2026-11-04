From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: avoid redundant bothHave closure and opt.options
Date: Wed, 04 Nov 2026 01:38:27 +0000
Message-ID: <582387.c6620180527@nixpkgs.nixlore.dev>
In-Reply-To: <582387@nixpkgs.nixlore.dev>
References: <582387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582387#issuecomment-6620180527
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping me on it, @llakala.

Claude and I are working on a couple more things in this area
Here's my slop (as in -- I'm not putting this up for review, just collaboration) which I think gets down to 3.7% fewer instructions:

- 596e37be3d2e
- bbdf072905a5
- 6c7adfbab6cc
- dbbe1583cd4c
- c095d131ebb5
- d634a3099f83
- dc24d0c1a6e5 - this one is ugly but is a nice win
