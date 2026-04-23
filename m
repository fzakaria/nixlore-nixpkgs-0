From: "jahkeup" <jahkeup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-networkd: Allow three value variant in ipv6AcceptRAConfig.RouteMetric option
Date: Thu, 23 Apr 2026 01:59:38 +0000
Message-ID: <507540.c4301215499@nixpkgs.nixlore.dev>
In-Reply-To: <507540@nixpkgs.nixlore.dev>
References: <507540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507540#issuecomment-4301215499
X-GitHub-Login: jahkeup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped into this today - noticed it was failing on an added int type check as a "missing option", so it's great to see a proper type added to clear up the intentional ambiguity from before. Thanks!
