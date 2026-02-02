From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-25.11 iteration 3 - 2026-01-25
Date: Mon, 02 Feb 2026 08:38:26 +0000
Message-ID: <483601.c3833742913@nixpkgs.nixlore.dev>
In-Reply-To: <483601@nixpkgs.nixlore.dev>
References: <483601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483601#issuecomment-3833742913
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * some postgresql variants fail on Hydra, even after many retries

This looks to me like another case of https://github.com/NixOS/nixpkgs/pull/368091#issuecomment-2567148001, which I believe has only been fixed in Lix not Nix, according to https://github.com/NixOS/nixpkgs/pull/368091#issuecomment-2571234689.
