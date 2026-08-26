From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s,rke2: clean up manifests via linkFarm on config changes
Date: Wed, 26 Aug 2026 20:00:47 +0000
Message-ID: <520433.rc3866276762@nixpkgs.nixlore.dev>
In-Reply-To: <520433@nixpkgs.nixlore.dev>
References: <520433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520433#discussion_r3866276762
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rancher/configuration.nix b/nixos/tests/rancher/configuration.nix

This test checks that nodes get properly configured. Auto-deploying manifests should be tested in the auto-deploy test, and are already covered there. Please remove the changes in this file.
