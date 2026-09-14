From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtc: 1.7.2 -> 1.8.1
Date: Mon, 14 Sep 2026 01:12:25 +0000
Message-ID: <562969.rc4001558256@nixpkgs.nixlore.dev>
In-Reply-To: <562969.patch.5fc894118b33@nixpkgs.nixlore.dev>
References: <562969@nixpkgs.nixlore.dev> <562969.patch.5fc894118b33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562969#discussion_r4001558256
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dtc/package.nix b/pkgs/by-name/dt/dtc/package.nix

im not entirely sure where the need was removed, but im not seeing any remaining usage of `which`. building is fine on all three major platforms without, and diffoscoping the outputs on x86_64-linux before and after removing it from this list doesn't show any meaningful difference. thus, i'm *fairly* certain this `which` input can be removed.

edit: github ate my comment's context. this was meant to be on the `which` in `nativeBuildInputs`.
