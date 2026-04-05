From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: switch to binary distribution from GCS
Date: Sun, 05 Apr 2026 11:37:07 +0000
Message-ID: <506671.r4059395256@nixpkgs.nixlore.dev>
In-Reply-To: <506671@nixpkgs.nixlore.dev>
References: <506671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506671#pullrequestreview-4059395256
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry-picked this change onto nixos-unstable and confirmed it works for me there. I also verified that the GCS URL is the one I see in e.g. `curl -fsSL https://claude.ai/install.sh | grep ^GCS_BUCKET=`
