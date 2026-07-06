From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fastapi: 0.136.3 -> 0.139.0
Date: Mon, 06 Jul 2026 13:32:33 +0000
Message-ID: <538958.c4893393759@nixpkgs.nixlore.dev>
In-Reply-To: <538958@nixpkgs.nixlore.dev>
References: <538958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538958#issuecomment-4893393759
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aish too many rebuilds for this stage of `staging-next`. I'll switch the base branch to `staging`, and let's use a version contraint on `fastapi` in the `disabledTests` line in https://github.com/NixOS/nixpkgs/pull/538898 .
