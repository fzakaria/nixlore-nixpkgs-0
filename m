From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/91] home-assistant: 2026.5.4 -> 2026.6.0
Date: Thu, 04 Jun 2026 14:23:21 +0000
Message-ID: <527384.c4623045865@nixpkgs.nixlore.dev>
In-Reply-To: <527384@nixpkgs.nixlore.dev>
References: <527384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527384#issuecomment-4623045865
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the high number of rebuilds is due to the zeroconf bump.

~I doubt anything breaks if we move that commit to staging: it only fixes a vulnerability. But it needs to be backported either way.~
EDIT: Disregard, that's just the latest patch release but we're making a bigger jump.
