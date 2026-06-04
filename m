From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Thu, 04 Jun 2026 18:05:11 +0000
Message-ID: <511524.c4624854650@nixpkgs.nixlore.dev>
In-Reply-To: <511524@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#issuecomment-4624854650
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the inner lean4 derivation (before the symlinkJoin) does not contain `leantar` -- @nadja-y 

You're right, I completely missed the new `leangz` in `wrapped`! I can confirm that the underlying `lean4` doesn't contain a `leantar` and my earlier comment is incorrect.
