From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_*: add additional CVEs to vulnerable versions
Date: Sun, 12 Jul 2026 10:06:23 +0000
Message-ID: <540440.c4950784892@nixpkgs.nixlore.dev>
In-Reply-To: <540440@nixpkgs.nixlore.dev>
References: <540440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540440#issuecomment-4950784892
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you get any response on Matrix? Which Matrix room did you ask it?



> Maybe we can just go off of [`master`/CONTRIBUTING.md#changes-acceptable-for-releases](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md?rgh-link-date=2026-07-12T09%3A32%3A58Z#changes-acceptable-for-releases) :/

The only relevant info here seems to be "Security fixes", which is in my interpretation fixing a security issue by a patch, version upgrade or something similar. I wouldn't call "marking a package vulnerable" a real security fix.

I'd consider this as a breaking change, as most of the previously building configs are broken after an update (without opting into using "insecure" packages or adding an exception), which shouldn't be backported. I could be a minority with this opinion, as I've seen other maintainers not agreeing with "build failure" issues caused by insecure packages (technically it's an intentional eval time failure), but from end user's perspective I'd say it's breaking.
