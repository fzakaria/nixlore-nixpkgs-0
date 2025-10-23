From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/coolercontrol: fix nvidia support
Date: Thu, 23 Oct 2025 22:32:59 +0000
Message-ID: <453147.c3439509796@nixpkgs.nixlore.dev>
In-Reply-To: <453147@nixpkgs.nixlore.dev>
References: <453147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453147#issuecomment-3439509796
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have added the fix to my current CoolerControl overlay (used the latest version) and applied the fix from #412720 that you provided. I can confirm it works in the same way as providing the correct paths.

Nice!

> You can close this PR if you would like to add it yourself, otherwise I can update this PR with the code that contains the fix, just let me know.

It didn't get merged because the way the nvidia module option was "deprecated" wasn't correct, and the OP never got back to the PR to fix it.

Do feel free to update this PR with that fix, if you feel up to the task of implementing the deprecation in a better manner. Would definitely prefer someone who can actually test the change on relevant hardware to submit & handle it. :)

> Moreover, I'm planning to create a separate PR to bump CoolerControl to the latest version. Can I tag you for review on that one?

We should get automatically requested for review when you touch the package expressions for coolercontrol in a PR, but feel free to ping me as well. I'll try to allocate some spoons to take a look at it.
