From: "robsliwi" <robsliwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible_2_{16,17}: fix build
Date: Fri, 05 Sep 2025 19:55:21 +0000
Message-ID: <440320.c3259584599@nixpkgs.nixlore.dev>
In-Reply-To: <440320@nixpkgs.nixlore.dev>
References: <440320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440320#issuecomment-3259584599
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> strict wheel dependency is not yet added for old ansible releases, hence substituteInPlace fails

Can you share a short reproducible example? Seems like at least hydra is happy building it?

Nonetheless thanks a lot for https://github.com/NixOS/nixpkgs/pull/440338! :medal_sports:
