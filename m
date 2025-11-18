From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove html5lib from check phase dependencies
Date: Tue, 18 Nov 2025 23:12:09 +0000
Message-ID: <463002.c3549816970@nixpkgs.nixlore.dev>
In-Reply-To: <463002@nixpkgs.nixlore.dev>
References: <463002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463002#issuecomment-3549816970
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I honestly don't care too much about who commits this to `main` and the whole PR and CI process in this repository is a bit daunting

It is really not, just target master for any PR. If it triggers to many rebuilds it goes to staging and then there are some extras for 25.05 which we don't have here.

> How can I get this the attention I think it deserves from `lib.team.sphinx`? It doesn't seem to be a team I can tag on Github.

Yeah, I think there is some work to get this synced but I am not watching that closely.

To get normally my attention you need to target PRs to master and then the CI requests my review on them if I am maintaining the packages.
