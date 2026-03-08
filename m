From: "tennysontbardwell" <tennysontbardwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rWrapper: makeWrapper too slow for many packages
Date: Sun, 08 Mar 2026 22:32:39 +0000
Message-ID: <497990.c4020160075@nixpkgs.nixlore.dev>
In-Reply-To: <497990@nixpkgs.nixlore.dev>
References: <497990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497990#issuecomment-4020160075
X-GitHub-Login: tennysontbardwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You should be more specific about what you expect

I am trying to report that the bash wrapper script, located at `/run/current-system/sw/bin/R`, takes more than 15s on my system to build the environment before it executes the actual R binary. That is to say, all executions of `R`, regardless of the arguments passed, takes 15s. I think that this wrapper script should take less than 1s.

I agree that there are many other things that would make me sad, such as R failing to start, or being very very slow for other reasons. However, in my mind, those are out of scope for this report.

Please follow up if I explain anything badly!
