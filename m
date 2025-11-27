From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] haskellPackages: stackage LTS 24.16 -> LTS 24.19
Date: Thu, 27 Nov 2025 09:43:40 +0000
Message-ID: <460624.c3584972362@nixpkgs.nixlore.dev>
In-Reply-To: <460624@nixpkgs.nixlore.dev>
References: <460624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460624#issuecomment-3584972362
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good, merging on the weekend seems realistic. Backporting the external interpreter things should be permissible since it does not break anything (we could also make it off by default), even after release if I'm not missing anything. But we should be sure at the point of backporting that it's the “final” API we are happy with.
