From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sun, 12 Oct 2025 14:12:23 +0000
Message-ID: <451168.c3394512736@nixpkgs.nixlore.dev>
In-Reply-To: <451168@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#issuecomment-3394512736
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is another thing to consider, brought up by @emilazy in https://github.com/NixOS/nixpkgs/pull/451312#issuecomment-3394493137:

> Will there be a useful error message if someone tries to use the merge bot after 90 days?

Currently, the bot only reacts when we actually have artifacts available. After 90 days - the bot will just be entirely silent and not do anything.

So, the answer is: No. It's even worse than missing a useful error message - the :eyes: will be there, but the job will never pick this up.
