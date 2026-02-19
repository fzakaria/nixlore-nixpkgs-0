From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksa: init at 2026.5.7.4397
Date: Thu, 19 Feb 2026 21:34:13 +0000
Message-ID: <492242.rc2830276043@nixpkgs.nixlore.dev>
In-Reply-To: <492242.patch.670a36178e0a@nixpkgs.nixlore.dev>
References: <492242@nixpkgs.nixlore.dev> <492242.patch.670a36178e0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492242#discussion_r2830276043
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/ksa/package.nix b/pkgs/by-name/ks/ksa/package.nix

You have `autoPatchelfHook`, but don't use it. It is generally a good idea to use it if you can rather than setting `LD_LIBRARY_PATH`.
