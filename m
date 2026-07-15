From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: add license information
Date: Wed, 15 Jul 2026 13:07:32 +0000
Message-ID: <540767.c4980917544@nixpkgs.nixlore.dev>
In-Reply-To: <540767@nixpkgs.nixlore.dev>
References: <540767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540767#issuecomment-4980917544
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * I noticed some very popular packages that have only  `+file LICENSE` defined, and they are marked as non-free, while they look free to me at first blink.

Does CRAN/BioC allow unfree? I don't think they do, but even so we can't default to unlimited so I'm not sure what to suggest.

In general this PR looks pretty good to me, and it's good timing in that we're bumping the package tree currently. Can we merge this into the r-updates branch instead of master?
