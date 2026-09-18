From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Fri, 18 Sep 2026 20:55:47 +0000
Message-ID: <535735.c5736066509@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#issuecomment-5736066509
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using an LD_AUDIT plug-in seems feasible on first glance and would neatly avoid patching glibc. It also has the added benefit that changes to the plug-in don't require a mass rebuild.

From what I can gather in this messy discussion, starting to record the cache in each binary seems somewhat uncontroversial. Maybe that's a good first step. 

From there we can take it further.
