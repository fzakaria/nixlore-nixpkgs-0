From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hf-xet: 1.4.2 -> 1.4.3; python3Packages.huggingface-hub: 1.5.0 -> 1.8.0; python3Packages.transformers: 5.3.0 -> 5.5.0
Date: Mon, 30 Mar 2026 22:46:46 +0000
Message-ID: <504839.rc3012560934@nixpkgs.nixlore.dev>
In-Reply-To: <504839.rc3012436351@nixpkgs.nixlore.dev>
References: <504839@nixpkgs.nixlore.dev> <504839.rc3012436351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504839#discussion_r3012560934
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/huggingface-hub/default.nix b/pkgs/development/python-modules/huggingface-hub/default.nix

Oh right, I'm so dumb. this is what `doCheck`  wasn't set to false.
We do only run the version check indeed.
