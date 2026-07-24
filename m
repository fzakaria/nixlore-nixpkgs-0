From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meta.problems: move unsupported platform support to meta.problems
Date: Fri, 24 Jul 2026 13:57:31 +0000
Message-ID: <545234.c5070648430@nixpkgs.nixlore.dev>
In-Reply-To: <545234@nixpkgs.nixlore.dev>
References: <545234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545234#issuecomment-5070648430
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been working on automatically running perf inside our CI to count instructions. The Eval Summary page prints a lot of deterministic stats, but numbers like cpuTime vary a ton, and I'd like to get rid of them. The CI mechanisms already support running perf, I just need to finish adding the logic to our compare script.
