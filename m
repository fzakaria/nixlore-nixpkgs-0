From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quark-goldleaf: 1.0.0 -> 1.2.0
Date: Wed, 24 Dec 2025 00:10:30 +0000
Message-ID: <467778.r3609588397@nixpkgs.nixlore.dev>
In-Reply-To: <467778@nixpkgs.nixlore.dev>
References: <467778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467778#pullrequestreview-3609588397
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

LGTM, checked and it still works.
One last change: now that fetchpatch is not used, could you also remove it from the function args at the top?
