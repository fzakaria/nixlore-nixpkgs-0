From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sat, 01 Nov 2025 14:50:57 +0000
Message-ID: <451168.c3476433985@nixpkgs.nixlore.dev>
In-Reply-To: <451168@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#issuecomment-3476433985
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a few more iterations testing this from various angle, fixing treefmt, rebasing to get rid of the already merged commit from the other PR - I am very confident in this thing now.

From review so far, the only open item is.. naming, of course. While I am happy to keep discussing this, I don't consider this a blocker.

The next step for me would be to test this in action.I have enough time today to closely monitor this for a while, so my plan is to stop the regular nixpkgs-merge-bot deployment and merge this - and then see what happens.
