From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.libquotient: 0.9.1 -> 0.9.5; fix use by library consumers
Date: Mon, 03 Nov 2025 17:04:51 +0000
Message-ID: <455083.r3412046458@nixpkgs.nixlore.dev>
In-Reply-To: <455083@nixpkgs.nixlore.dev>
References: <455083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455083#pullrequestreview-3412046458
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixpkgs-review` refusing to build is probably because `olm` is marked as vulnerable.

I've verified that it builds successfully with `NIXPKGS_ALLOW_INSECURE=1` on `aarch64-linux` so this also fixes https://hydra.nixos.org/build/310590931.

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>
