From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/metrics.nix: fix the jq to count derivations
Date: Thu, 18 Sep 2025 18:19:58 +0000
Message-ID: <444082.c3308966160@nixpkgs.nixlore.dev>
In-Reply-To: <444082@nixpkgs.nixlore.dev>
References: <444082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444082#issuecomment-3308966160
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I validated that `nix-env -qa --drv-path | wc -l` and this method produce the exact same number.
