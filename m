From: "cakeforcat" <cakeforcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksa: init at 2026.5.7.4397
Date: Tue, 07 Jul 2026 17:43:48 +0000
Message-ID: <492242.rc3538530751@nixpkgs.nixlore.dev>
In-Reply-To: <492242.rc2830276043@nixpkgs.nixlore.dev>
References: <492242@nixpkgs.nixlore.dev> <492242.rc2830276043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492242#discussion_r3538530751
X-GitHub-Login: cakeforcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/ksa/package.nix b/pkgs/by-name/ks/ksa/package.nix

you can have autoPatchelfHook do the LD_LIBRARY_PATH setting on its own, see how it's done in the ds4u package
