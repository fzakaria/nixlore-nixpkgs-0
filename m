From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.prefect: 3.5.0 -> 3.7.0
Date: Mon, 11 May 2026 09:03:02 +0000
Message-ID: <514306.c4419064428@nixpkgs.nixlore.dev>
In-Reply-To: <514306@nixpkgs.nixlore.dev>
References: <514306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514306#issuecomment-4419064428
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We probably need to fix valkey on 25.11 before attempting backports.

https://hydra.nixos.org/job/nixos/release-25.11/nixpkgs.valkey.x86_64-linux
https://github.com/NixOS/nixpkgs/issues/387010
