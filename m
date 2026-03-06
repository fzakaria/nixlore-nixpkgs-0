From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio: drop
Date: Fri, 06 Mar 2026 13:07:10 +0000
Message-ID: <489416.c4011649306@nixpkgs.nixlore.dev>
In-Reply-To: <489416@nixpkgs.nixlore.dev>
References: <489416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489416#issuecomment-4011649306
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that https://github.com/NixOS/nixpkgs/pull/468728 has been merged, I think we can continue with this PR. Therefore I:

- Rebased on `master`
- Verified that `nix-build -A stremio` still throws
- Verified that `nix-build -A stremio-linux-shell` works as you would expect due to the throw message
  - See #468728
- Verified that `nix-env -qaP -f . --show-trace` still passes

(All tested on `x86_64-linux`)
