From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build(deps): bump actions/checkout from 4.2.2 to 5.0.0
Date: Mon, 11 Aug 2025 15:28:16 +0000
Message-ID: <432842.r3106424315@nixpkgs.nixlore.dev>
In-Reply-To: <432842@nixpkgs.nixlore.dev>
References: <432842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432842#pullrequestreview-3106424315
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The "breaking" change here is the usage of Node 24 now. That seems to be available on the GHA runners, so no problem since we don't use custom runners.

The only relevant change are dependencies, everything else seems to be readme and such.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
