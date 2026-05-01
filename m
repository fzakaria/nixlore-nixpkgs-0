From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.4.9 -> 2.5.19
Date: Fri, 01 May 2026 18:17:10 +0000
Message-ID: <435641.r4212645486@nixpkgs.nixlore.dev>
In-Reply-To: <435641@nixpkgs.nixlore.dev>
References: <435641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435641#pullrequestreview-4212645486
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@dstremur Thank you for your hard work on this! For the reasons discussed earlier in the PR, we are not going to replace the default `gnupg` 2.4 with 2.5.

Please feel free to add a non-default `gnupg_25_experimental` (the "experimental" is my preference, as this matches the [FreePG understanding](https://openpgp.simplelists.com/freepg/msg/39506029/) of the branch) in this, or another PR, if you'd like.
