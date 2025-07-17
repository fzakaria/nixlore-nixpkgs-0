From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: assert that `env` is an attrset
Date: Thu, 17 Jul 2025 21:31:06 +0000
Message-ID: <426211.c3085554672@nixpkgs.nixlore.dev>
In-Reply-To: <426211@nixpkgs.nixlore.dev>
References: <426211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426211#issuecomment-3085554672
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, this is pretty screwy. Maybe it's a kneejerk reaction, I feel like this PR is going in the wrong direction: how can we enforce `env` being an attrset more broadly instead of only when `__structuredAttrs` is set?

Reading the linked issue, I saw that @eclairevoyant gave it a 👍🏻 -- maybe you or they could say more about the cases that led to this PR? Is there a derivation (whether in nixpkgs or not) that uses env as non-attrs?
