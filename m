From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toml11: only build tests when they're enabled & use system `doctest`/`nlohmann_json`
Date: Sat, 18 Oct 2025 23:31:57 +0000
Message-ID: <450200.c3419062270@nixpkgs.nixlore.dev>
In-Reply-To: <450200@nixpkgs.nixlore.dev>
References: <450200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450200#issuecomment-3419062270
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last update was also against `staging` (#442682) though it likely caused more builds compared to this PR (if presumably @Scrumplex estimate about rebuilt packages is correct).

We can also target `nixos-staging` but any noticable `toml11` changes will cause a lot of rebuilds either way.
