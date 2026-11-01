From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] singularity: 4.4.1 -> 4.4.2
Date: Sun, 01 Nov 2026 22:29:36 +0000
Message-ID: <528612.c6564840331@nixpkgs.nixlore.dev>
In-Reply-To: <528612@nixpkgs.nixlore.dev>
References: <528612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528612#issuecomment-6564840331
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we rebase this feature branch to utilise memSize changes in PR https://github.com/NixOS/nixpkgs/pull/581933?

Actually, it was already rebased, so the `memSize` change was not helping. I needed the other fix I removed thinking it would only be necessary for `4.5.0`. Should be good now.
