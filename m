From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: update on 2025-07-24
Date: Tue, 05 Aug 2025 21:54:32 +0000
Message-ID: <428161.c3156762940@nixpkgs.nixlore.dev>
In-Reply-To: <428161@nixpkgs.nixlore.dev>
References: <428161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428161#issuecomment-3156762940
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI [these errors](https://github.com/NixOS/nixpkgs/pull/428161#issuecomment-3119626115) (also observed in #429061) might just be flaky tests relying on timing and should be fixed by: [nvim-neotest/neotest#529](https://github.com/nvim-neotest/neotest/pull/529) (at least they are for [me](https://github.com/obreitwi/dot_nixos/commit/331ec245ca8d98023b1a604fb14810b88bf69845#diff-5a538de8413ccd93908d03842929211423e79b61443be84549065a234ab3fa78)).

Seems like it worked! Now that https://github.com/NixOS/nixpkgs/pull/431170 has been merged, the package builds fine!

Thanks :)
