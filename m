From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdash: Remove
Date: Thu, 11 Jun 2026 09:07:10 +0000
Message-ID: <530643.r4475298063@nixpkgs.nixlore.dev>
In-Reply-To: <530643@nixpkgs.nixlore.dev>
References: <530643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530643#pullrequestreview-4475298063
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that attempting to build `kdash` throws as expected
- Verified that `nix-env -qaP -f . --show-trace` still passes

Thanks! Let's wait for https://github.com/NixOS/nixpkgs/pull/530639 to get merged and then send it. :)

Reviewed-by: thunze <thunze@users.noreply.github.com>
