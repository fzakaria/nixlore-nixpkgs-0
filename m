From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc{14,15}: Pick c++tools --enable-default-pie patch
Date: Wed, 17 Dec 2025 06:32:18 +0000
Message-ID: <470346.c3663866865@nixpkgs.nixlore.dev>
In-Reply-To: <470346@nixpkgs.nixlore.dev>
References: <470346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470346#issuecomment-3663866865
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will cause conflicts on `gcc-16`. Proposed a limit on `gcc-14`/`-15` as:
- https://github.com/NixOS/nixpkgs/pull/471572
