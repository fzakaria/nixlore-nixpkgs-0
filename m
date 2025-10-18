From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: allow spaces in pathsToLink
Date: Sat, 18 Oct 2025 22:43:20 +0000
Message-ID: <451871.r3353847296@nixpkgs.nixlore.dev>
In-Reply-To: <451871@nixpkgs.nixlore.dev>
References: <451871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451871#pullrequestreview-3353847296
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me. There’s a potential overriding pitfall if someone is monkey‐patching `pathsToLink`, but that doesn’t seem like a big deal. `finalAttrs` would fix it, but not sure if `runCommand` supports that.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
