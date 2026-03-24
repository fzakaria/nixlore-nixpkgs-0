From: "arturocs" <arturocs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmg-wayland: 0.8.8 -> 0.8.9
Date: Tue, 24 Mar 2026 06:30:53 +0000
Message-ID: <482965.c4115755496@nixpkgs.nixlore.dev>
In-Reply-To: <482965@nixpkgs.nixlore.dev>
References: <482965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482965#issuecomment-4115755496
X-GitHub-Login: arturocs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, both rmg and rmg-wayland fail to compile on nixpkgs-unstable. I searched through the issues and found this PR. I tested it to see if the update would fix the error, but it also fails. It seems this commit is needed for it to compile correctly: https://github.com/Rosalie241/RMG/commit/7e4e402f277803d3a998e96ea04064063bd1551a. Could we add it as a patch?
