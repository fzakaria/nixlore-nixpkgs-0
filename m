From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neofetch: drop
Date: Mon, 02 Mar 2026 17:59:08 +0000
Message-ID: <495887.r3877795414@nixpkgs.nixlore.dev>
In-Reply-To: <495887@nixpkgs.nixlore.dev>
References: <495887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495887#pullrequestreview-3877795414
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- There are probably still a lot of consumers of this package (outside of nixpkgs), but I agree with the removal, especially since the project has been archived upstream.
- Diff LGTM
- Verified that `nix-env -qaP -f . --show-trace` succeeds on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
