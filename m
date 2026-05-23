From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.triton: 3.6.0 -> 3.7.0; python3Packages.torch: 2.11.0 -> 2.12.0
Date: Sat, 23 May 2026 08:36:05 +0000
Message-ID: <519925.c4524843741@nixpkgs.nixlore.dev>
In-Reply-To: <519925@nixpkgs.nixlore.dev>
References: <519925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519925#issuecomment-4524843741
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you add the following to prevent a runtime dependency on torch's dev output?

Why not, but ideally we would need to patch all packages that have `torch` in their `dependencies` right?
What's the point of doing it for two of them if end users will likely be pulling `torch.dev` because of a random other package anyway?
(Maybe I'm missing something).
