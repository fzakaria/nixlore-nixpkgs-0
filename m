From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: reenable Hydra build
Date: Fri, 05 Jun 2026 00:54:46 +0000
Message-ID: <528135.c4627213701@nixpkgs.nixlore.dev>
In-Reply-To: <528135@nixpkgs.nixlore.dev>
References: <528135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528135#issuecomment-4627213701
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building the wrapper in Hydra and fetching locally is actually more expensive than just running the wrapper locally directly since there's nothing really to cache in a wrapper. You'll essentially pull from Hydra and still perform the wrapper locally. So it is slightly undesirable to build wrappers in Hydra.
