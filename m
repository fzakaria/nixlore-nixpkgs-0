From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Sat, 30 May 2026 19:46:14 +0000
Message-ID: <509450.c4584239409@nixpkgs.nixlore.dev>
In-Reply-To: <509450@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#issuecomment-4584239409
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feedback addressed:
 * I've waited for after the 26.05 release, per @emilazy's hesitant feeling in [this comment](https://github.com/NixOS/nixpkgs/pull/509450#pullrequestreview-4182758288).
 * I've renamed the module-specific option from `stateVersion` to `stateRevision`, changing all related names accordingly, per @emilazy's concern in [this comment](https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3148928213).
 * I've rewritten the documentation to conform to @hsjobeki's suggestion in [this comment](https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3122901253).

I'm therefore reasserting the doöcracy principle and announcing that I plan to self-merge this PR in **two weeks** (June 13) if nobody has any more feedback for me before then. Let's get something done.
