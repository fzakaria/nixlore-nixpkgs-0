From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: block PRs targeting master which have too many rebuilds
Date: Tue, 02 Sep 2025 16:55:10 +0000
Message-ID: <439634.c3246104465@nixpkgs.nixlore.dev>
In-Reply-To: <439634@nixpkgs.nixlore.dev>
References: <439634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439634#issuecomment-3246104465
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm opening this issue because I accidentally [merged a PR](https://github.com/NixOS/nixpkgs/pull/439193) which [rebuilt Darwin's stdenv](https://github.com/NixOS/nixpkgs/pull/439193#issuecomment-3243794111) through use of the merge queue feature. I received a ✅ before getting the labels, hit the auto merge button, and went downstairs to the Labor Day party already in progress. Bad! I would very much like to continue to do everything outlined above... **and** have a failsafe to prevent damage.

CC @NixOS/nixpkgs-ci @emilazy @ElvishJerricco
