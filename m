From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librewolf-unwrapped: 154.0-2 -> 154.0.1-2
Date: Wed, 26 Aug 2026 20:22:54 +0000
Message-ID: <556783.r5034746317@nixpkgs.nixlore.dev>
In-Reply-To: <556783@nixpkgs.nixlore.dev>
References: <556783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556783#pullrequestreview-5034746317
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks. Yea looks good to me. Didn't want to block this, just good for the future.

Cleanup: `fetchSubmodules = true;` is redundant as upstream source doesn't contain any since [`8d62bd7`](https://librewolf.dev/librewolf/source/commit/8d62bd79c51f02e67267cd8cc962a9822d0c328d).

https://github.com/NixOS/nixpkgs/blob/724e3ecb5ac33e517f01c9aa9c95de6768ae460f/pkgs/by-name/li/librewolf-unwrapped/src.nix#L11-L18

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
