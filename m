From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/acl: init
Date: Mon, 08 Dec 2025 13:20:32 +0000
Message-ID: <462597.r3552068529@nixpkgs.nixlore.dev>
In-Reply-To: <462597@nixpkgs.nixlore.dev>
References: <462597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462597#pullrequestreview-3552068529
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The derivation build set-up is kind of hacky, and might break in the future (e.g. if acl is turned into a `__structuredAttrs` derivation), but it's fine for now. LGTM.

Reviewed-by: balsoft <balsoft@users.noreply.github.com>
