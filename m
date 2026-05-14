From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [staging-next] haskellPackages.ihp: pin to hasql 1.10
Date: Thu, 14 May 2026 10:18:42 +0000
Message-ID: <519795.c4449777170@nixpkgs.nixlore.dev>
In-Reply-To: <519795@nixpkgs.nixlore.dev>
References: <519795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519795#issuecomment-4449777170
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The alternative would be to cherry-pick the `ihp` fix onto staging-next?

Maybe that's easier. It *should* only cause like a dozen rebuilds per platform, but it doesn't seem like CI is going to be able to figure that out.
