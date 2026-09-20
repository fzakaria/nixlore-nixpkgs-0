From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gvisor: make the package updateable by nixpkgs-update
Date: Sun, 20 Sep 2026 17:59:35 +0000
Message-ID: <565284.rc4057644914@nixpkgs.nixlore.dev>
In-Reply-To: <565284.patch.3436c8f4debd@nixpkgs.nixlore.dev>
References: <565284@nixpkgs.nixlore.dev> <565284.patch.3436c8f4debd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565284#discussion_r4057644914
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvisor/update.sh b/pkgs/by-name/gv/gvisor/update.sh

Isn't this covered by `nix-update --version-regex '^release-(.*)'`? If the version is tagged on GitHub there is also no need to split the `version` field of derivation from the `rev` field of `fetchFromGitHub`, but clankers love unnecessary complexity.
