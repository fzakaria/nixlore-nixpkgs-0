From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskwarrior2: fix build with cmake>=4
Date: Thu, 09 Oct 2025 20:44:45 +0000
Message-ID: <450177.c3387436817@nixpkgs.nixlore.dev>
In-Reply-To: <450177@nixpkgs.nixlore.dev>
References: <450177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450177#issuecomment-3387436817
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why would anyone have that directive more than once in a repo though?

i didn't look at the exact reason in taskwarrior - prusa slicer has a similar situation going on, over there the reason is vendored deps having their own cmake files. Which (by logic of being vendored) use whatever cmake things upstream-upstream defined. In the case of taskwarrior, this is probably not actually vendor deps, but there is legitimate scenarios.
