From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bencode: drop
Date: Thu, 09 Apr 2026 20:10:21 +0000
Message-ID: <508406.r4085122099@nixpkgs.nixlore.dev>
In-Reply-To: <508406@nixpkgs.nixlore.dev>
References: <508406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508406#pullrequestreview-4085122099
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified lack of upstream maintenance: https://github.com/fbdtemme/bencode
- Verified that the package has been broken for a long time: https://hydra.nixos.org/build/324449108
- Verified that bencode now fails to eval
- Verified that `nix-env -qaP -f . --show-trace` still passes

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
