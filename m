From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scipp: fix 25.08.0 hash from #438905
Date: Sun, 21 Sep 2025 13:03:14 +0000
Message-ID: <444684.c3315982812@nixpkgs.nixlore.dev>
In-Reply-To: <444684@nixpkgs.nixlore.dev>
References: <444684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444684#issuecomment-3315982812
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note how r-ryantm's PR was merged on August 31st, but upstream's release seems to be from September 1st: https://github.com/scipp/scipp/releases/tag/25.08.0

Ahh yes I see. Makes sense. Thanks for the clarification. I guess it could be an argument to pin to a commit hash and get a notice when that happens...at least if particular projects develop a habit of this.

Same problem with github actions workflows publishers is motive behind https://github.com/sethvargo/ratchet for example.
