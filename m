From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rauthy: init module
Date: Mon, 08 Jun 2026 08:36:52 +0000
Message-ID: <513768.c4646825864@nixpkgs.nixlore.dev>
In-Reply-To: <513768@nixpkgs.nixlore.dev>
References: <513768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513768#issuecomment-4646825864
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on your PR, i created a rauthy NixOS module that provides a way of using the built-in bootstrapping of rauthy via a link farm and renamed the postgresql options (it seems that postgresql.createLocally is often used in other nixos modules). In addition, I added three additional hardening args to the systemd service (at the end of serviceConfig). I've been using this for a few weeks now and it works as expected: https://github.com/dfki-ebls/raise-infra/blob/main/nixos/options/rauthy.nix
