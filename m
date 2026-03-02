From: "nekohasekai" <nekohasekai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-geoip, sing-geosite: stop packaging .db files
Date: Mon, 02 Mar 2026 06:45:03 +0000
Message-ID: <495720.c3982470921@nixpkgs.nixlore.dev>
In-Reply-To: <495720@nixpkgs.nixlore.dev>
References: <495720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495720#issuecomment-3982470921
X-GitHub-Login: nekohasekai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please simply remove the geodb packages as Alpine's packagers did. Keeping these packages seems to recommend a dependency approach to our users that is not actually recommended (relying on a slow-updating package manager package instead of actually online HTTPS files that are updated on demand via ETAG).
