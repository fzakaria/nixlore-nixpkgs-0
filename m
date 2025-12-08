From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hercules-ci-agent: Fix build on aarch64-darwin
Date: Mon, 08 Dec 2025 23:21:06 +0000
Message-ID: <463879.c3629447047@nixpkgs.nixlore.dev>
In-Reply-To: <463879@nixpkgs.nixlore.dev>
References: <463879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463879#issuecomment-3629447047
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @wolfgangwalther. I haven't quite figured that one out either. The bad commit produced a different problem, and some more recent commits actually built successfully somehow.

The good news is I've found a new workaround that doesn't require any changes to GHC or anything like that.
It's isolated to hercules-ci-agent, and it gets the job done.
