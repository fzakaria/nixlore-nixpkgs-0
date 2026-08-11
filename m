From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 2.32.6 -> 2.33.7
Date: Tue, 11 Aug 2026 08:22:54 +0000
Message-ID: <551097.c5250753597@nixpkgs.nixlore.dev>
In-Reply-To: <551097@nixpkgs.nixlore.dev>
References: <551097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551097#issuecomment-5250753597
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@applePrincess, turns out, that test failed on `machine_simple`, which run with internal mode (all lines with error message stated `machine_simple`)
https://github.com/NixOS/nixpkgs/blob/591ba54809343c664976927590c21a9cd7f0b5dc/nixos/tests/n8n.nix#L20-L22

Thus, I do not think tath the Issue is related to the problem we had
