From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtc: 1.7.2 -> 1.8.1
Date: Thu, 24 Sep 2026 19:56:48 +0000
Message-ID: <562969.c5821230705@nixpkgs.nixlore.dev>
In-Reply-To: <562969@nixpkgs.nixlore.dev>
References: <562969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562969#issuecomment-5821230705
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for reasons i am entirely baffled by, somewhere between 5fc894118b338a35662667003c65d818b463abaa and df86a64381c35f30147a1995002f03cfe8b678e6, this started failing to build on staging-next for aarch64-darwin. it seems like clang doesn't recognize `-Werror=discarded-qualifiers`? or perhaps it wasn't getting passed before, but now it is (a result of the meson 1.12.1 upgrade, perhaps)? see https://hydra.nixos.org/build/346564273/step/30/log.
