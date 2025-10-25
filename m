From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: fix build on Darwin by preferring frameworks
Date: Sat, 25 Oct 2025 05:45:02 +0000
Message-ID: <455458.c3445923349@nixpkgs.nixlore.dev>
In-Reply-To: <455458@nixpkgs.nixlore.dev>
References: <455458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455458#issuecomment-3445923349
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this may need to go to `staging` since it rebuilds qt. Alternatively, I could make this patch conditional to Darwin (since it only matters there anyway), which would "only" entail rebuilding all Darwin qt dependents instead of all qt dependents.
