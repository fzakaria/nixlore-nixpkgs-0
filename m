From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glpi-agent: fix cpu and memory reporting in inventory
Date: Mon, 28 Sep 2026 17:20:38 +0000
Message-ID: <563155.r5342271942@nixpkgs.nixlore.dev>
In-Reply-To: <563155@nixpkgs.nixlore.dev>
References: <563155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563155#pullrequestreview-5342271942
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Discussed with @liberodark (author) during NixCon's hacking time.
- The `ProcSubset` relaxing is the fix making it work.
- The `CapabilityBoundingSet`/`AmbientCapabilities` restriction is enough to keep it work (`CAP_SYS_ADMIN` was too much rights).

Reviewed-by: ju1m <ju1m@users.noreply.github.com>
