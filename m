From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Thu, 23 Apr 2026 18:05:32 +0000
Message-ID: <479368.c4306678368@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-4306678368
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding that older configs can not be rebuid easily:

Recently I was rebuilding an old config of mine and it did fail to download the [enpass](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/en/enpass/package.nix#L88) package. This package has the `unfree` license, so the binary/package has not been cached! I did not look into why and just removed that package from my config and rebuilt it.

I think this problem has any package that is licensed as `unfree`. The distribution website could be down or have a different CA and so on and then older builds will fail.

So, I feel like ensuring that older builds do not fail for an `unfree` package could be asking too much? But I do not have any experience with that other than my very recent experience with enpass on my system.
