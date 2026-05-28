From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: 1.9.0-993 -> 2.0.0-19
Date: Thu, 28 May 2026 16:44:48 +0000
Message-ID: <463804.c4566278727@nixpkgs.nixlore.dev>
In-Reply-To: <463804@nixpkgs.nixlore.dev>
References: <463804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463804#issuecomment-4566278727
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't repro this unfortunately; iirc can't a "segfault" in giac's test suite actually be due to several things besides invalid memory accesses?
My spidey sense tells me this might be an OOM or stack size issue on the CI infra, but I could be wildly off base.
I'll try tinkering with `ulimit` and seeing if I can hit these errors on my machine.
