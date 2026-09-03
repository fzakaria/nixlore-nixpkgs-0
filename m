From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffado: 2.4.9 -> 2.5.0, switch to expat, remove glibmm dep
Date: Thu, 03 Sep 2026 12:40:35 +0000
Message-ID: <559517.c5525902496@nixpkgs.nixlore.dev>
In-Reply-To: <559517@nixpkgs.nixlore.dev>
References: <559517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559517#issuecomment-5525902496
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context: glib update (https://github.com/NixOS/nixpkgs/pull/559510) may break the pinned abi on `glibmm`. We have two ways to deal with that for ffado: remove ffado entirely, or remove glibmm from its inputs. This is my attempt at doing the latter, after K900 said last time they attempted removing ffado people complained.
