From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: add enableRecommendedAlgorithms option
Date: Fri, 02 Jan 2026 04:33:23 +0000
Message-ID: <471330.c3704446603@nixpkgs.nixlore.dev>
In-Reply-To: <471330@nixpkgs.nixlore.dev>
References: <471330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471330#issuecomment-3704446603
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The final segment in this IP is allocated according to the alphabetical order of machines in this test.

Ah, I remember getting once confused by this, and adding a comment in 41911ed9d2ce9bc43fa32d796a62697bc62641b9. Alas, that comment wasn't enough, so I've updated this PR to rename the order-dependent machine to be alphabetically low (prefix with "aaa") so its IP ~won't change as new machines/tests are added.
