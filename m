From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termite: remove broken package with no live upstream
Date: Fri, 22 May 2026 15:49:29 +0000
Message-ID: <522784.r4346842297@nixpkgs.nixlore.dev>
In-Reply-To: <522784@nixpkgs.nixlore.dev>
References: <522784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522784#pullrequestreview-4346842297
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that `nix-build -A termite` throws as expected on `x86_64-linux`
- Verified that `nix-env -qaP -f . --show-trace` still passes on `x86_64-linux`

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
