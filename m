From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pgbackrest: make the SFTP key accessible for postgres
Date: Thu, 27 Aug 2026 07:52:06 +0000
Message-ID: <556686.c5436055057@nixpkgs.nixlore.dev>
In-Reply-To: <556686@nixpkgs.nixlore.dev>
References: <556686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556686#issuecomment-5436055057
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther Thats a shame. You are the only maintainer of this module. Do you have any suggestion how to proceed with these 6 PRs then? Should I close them? Or is there anyone else I can ask to review these?

A couple weeks ago I tried using this module for the first time and ran into a lot of issues. It took me a lot of my human time to understand how pgbackrest interacts with postgres and what permissions need to be set where. I then implemented all of these fixes on top of the existing module and have been running these in my own setup since then. By upstreaming these fixes in these 6 PRs I hope to save other people from running into the same problems as me.

It took me roughly 2 days to extract these 6 clean and well structured PRs from my setup. I spent a lot of my time thinking about how to make these PRs minimal and self encapsulated so that they are easy to understand and require minimum amount of time to review. Now you dont even bother to look at them. 

So next time I create a PR in nixpkgs, I will just lie about my AI usage so the work I invested in my PRs is not wasted.
