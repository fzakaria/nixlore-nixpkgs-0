From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goverlay: 1.9.2 -> 1.9.3
Date: Mon, 05 Oct 2026 01:02:59 +0000
Message-ID: <569881.c5986346527@nixpkgs.nixlore.dev>
In-Reply-To: <569881@nixpkgs.nixlore.dev>
References: <569881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569881#issuecomment-5986346527
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still not quite able to get the tests to work. Think there must be some phase ordering issue since not all packages are built out, so it's missing `bgmod` by checkPhase. Also requires a patch since it's trying to call from `/bin/`. Will just keep tests out for a while until there's a future version where everything is ironed out. Never had any issues before tests were introduced as well, but could be painful when a new tool is added without anything balking.

For now just included a tmp home hook that all other lazarus projects use.
