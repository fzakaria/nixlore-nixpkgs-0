From: "nemoola" <nemoola@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tailscale-serve: wait for backend readiness
Date: Mon, 27 Jul 2026 12:07:34 +0000
Message-ID: <546003.rc3656903195@nixpkgs.nixlore.dev>
In-Reply-To: <546003.rc3653744769@nixpkgs.nixlore.dev>
References: <546003@nixpkgs.nixlore.dev> <546003.rc3653744769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546003#discussion_r3656903195
X-GitHub-Login: nemoola
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tailscale-serve.nix b/nixos/tests/tailscale-serve.nix

Thanks. I changed the test to use `services.tailscale.package` and removed the service overrides.

Translated with GPT-5.6-sol.
