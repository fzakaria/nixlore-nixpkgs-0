From: "Leha44581" <Leha44581@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksa: init at 2026.5.7.4397
Date: Thu, 19 Feb 2026 23:21:21 +0000
Message-ID: <492242.rc2830620870@nixpkgs.nixlore.dev>
In-Reply-To: <492242.rc2830276043@nixpkgs.nixlore.dev>
References: <492242@nixpkgs.nixlore.dev> <492242.rc2830276043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492242#discussion_r2830620870
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/ksa/package.nix b/pkgs/by-name/ks/ksa/package.nix

I am using it, it only needs to be in `nativeBuildInputs` to work
You see it in logs, when building the package

It needs both `autoPatchelfHook` and `LD_LIBRARY_PATH`, if i remove one or the other, it does not work
