From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: 1.9.0-993 -> 2.0.0-19
Date: Sat, 22 Nov 2025 13:14:12 +0000
Message-ID: <463804.c3566700320@nixpkgs.nixlore.dev>
In-Reply-To: <463804@nixpkgs.nixlore.dev>
References: <463804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463804#issuecomment-3566700320
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, to clarify `buffer` is being indexed by C = 3, when it is only of size 3, so an OOB error gets thrown at runtime. The value of `cmax` is 3 (hence why `buffer` is of size 3) and `pivots = { {2, 2} }`. I was able to infer the values of variables that were optimized out by stepping through in a debugger until I hit the exception.
