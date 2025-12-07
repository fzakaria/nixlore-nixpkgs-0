From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests/cosmic: test more GUI packages
Date: Sun, 07 Dec 2025 16:52:04 +0000
Message-ID: <468715.c3622521904@nixpkgs.nixlore.dev>
In-Reply-To: <468715@nixpkgs.nixlore.dev>
References: <468715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468715#issuecomment-3622521904
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build on `aarch64-linux` because [firefox stopped building](https://hydra.nixos.org/job/nixpkgs/unstable/firefox-unwrapped.aarch64-linux) (since [315958011](https://hydra.nixos.org/build/315958011)).
