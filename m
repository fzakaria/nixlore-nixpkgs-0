From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calibre: 8.16.2 -> 9.4.0; python3.13 -> python3.14; fix build
Date: Tue, 03 Mar 2026 19:23:35 +0000
Message-ID: <494483.c3993059072@nixpkgs.nixlore.dev>
In-Reply-To: <494483@nixpkgs.nixlore.dev>
References: <494483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494483#issuecomment-3993059072
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Decisions:

1. Is updating to python3.14 ok here?
2. Is [working around](https://github.com/NixOS/nixpkgs/pull/494483/commits/0431d32b1175dae6f471d9cea3c9fc664d9fe25d) https://github.com/NixOS/nixpkgs/issues/493843 until https://github.com/NixOS/nixpkgs/pull/493988 passes through staging ok?
3. Should this be backported to 25.11? It contains security fixes, but it's also a major version bump and it depends on python 3.14.
