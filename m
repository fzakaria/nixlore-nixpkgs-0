From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqalculate: 5.13.0 -> 5.13.1
Date: Wed, 07 Oct 2026 13:42:00 +0000
Message-ID: <571269.c6039228978@nixpkgs.nixlore.dev>
In-Reply-To: <571269@nixpkgs.nixlore.dev>
References: <571269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571269#issuecomment-6039228978
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked that with this PR, `nix run -Lf. libqalculate -- 'solve(e^x = ln(x))'` doesn't crash. I also have a running nixpkgs-review process that's choking on leaf packages long beyond `libqalculate`. I think this is good to go.
