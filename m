From: "three" <three@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karakeep: 0.26.0 -> 0.27.0
Date: Fri, 12 Sep 2025 22:15:48 +0000
Message-ID: <441830.c3286986135@nixpkgs.nixlore.dev>
In-Reply-To: <441830@nixpkgs.nixlore.dev>
References: <441830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441830#issuecomment-3286986135
X-GitHub-Login: three
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TimEnglart You're right that start-workers isn't working. Thanks for catching this! I didn't notice article fetching wasn't working, or look at the logs closely enough. This is broken right now.

I tested your commit and does solve the problem. If it's okay with you, I'll pull that into this PR.
