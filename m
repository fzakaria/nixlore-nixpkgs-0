From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] formats.kdl: init (usage ergonomics)
Date: Sun, 20 Jul 2025 07:21:56 +0000
Message-ID: <426828.c3093830444@nixpkgs.nixlore.dev>
In-Reply-To: <426828@nixpkgs.nixlore.dev>
References: <426828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426828#issuecomment-3093830444
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nice work! these are angles i definitely had not taken into account at #412029.

it maybe does feel unfortunate aspects like extent of laziness aren't as easy to test.

on others having worked on kdl from nix and might be able to provide feedback, i can mostly find home-manager's `toKDL` function @h7x4 wrote for its zellij module - a function further worked on by @GaetanLepage and @quentinmit.
