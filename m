From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] premid: drop
Date: Sat, 04 Apr 2026 07:45:26 +0000
Message-ID: <506529.r4058297043@nixpkgs.nixlore.dev>
In-Reply-To: <506529@nixpkgs.nixlore.dev>
References: <506529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506529#pullrequestreview-4058297043
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified lack of upstream maintenance at https://github.com/PreMiD/Linux
- Verified that `nix-build -A premid` now throws
- Verified that `nix-env -qaP -f . --show-trace` still passes
- Verified that there are no other mentions of `premid` besides the throw

Reviewed-by: thunze <thunze@users.noreply.github.com>
