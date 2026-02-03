From: "hideyosh1" <hideyosh1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wine: 10.0->11.0 and wine-staging: 10.20->11.1
Date: Tue, 03 Feb 2026 00:02:14 +0000
Message-ID: <484145.c3837918824@nixpkgs.nixlore.dev>
In-Reply-To: <484145@nixpkgs.nixlore.dev>
References: <484145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484145#issuecomment-3837918824
X-GitHub-Login: hideyosh1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just got home, i've moved wineWowPackages to aliases.nix and added a warning there -- is it fine? i see that the evals are failing, i tihnk we need to update wineasio, slushload, synthesia, opentrack, and some of the tests...
