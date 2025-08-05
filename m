From: "robsliwi" <robsliwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ansible-core: 2.18.7 -> 2.19.0
Date: Tue, 05 Aug 2025 07:58:46 +0000
Message-ID: <428656.c3153997178@nixpkgs.nixlore.dev>
In-Reply-To: <428656@nixpkgs.nixlore.dev>
References: <428656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428656#issuecomment-3153997178
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just spend some time debugging those failures and it seems that upstream didn't cope with them yet. At least for `ansible-runner` there is no newer version than the current `2.4.1`, a build from the `dev` branch builds successful. I think we need to wait for upstream to release a new version?

`pytest-ansible` is available upstream in `v25.6.3` and could be updated with some work, the current derivation does not build bumping the hash and version.

`ansible-kernel`, what is this? Released: Feb 11, 2022, do we really need this?
