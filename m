From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.attrsets.mergeAttrsList: simplify
Date: Mon, 13 Jul 2026 02:55:52 +0000
Message-ID: <541292.c4954016396@nixpkgs.nixlore.dev>
In-Reply-To: <541292@nixpkgs.nixlore.dev>
References: <541292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541292#issuecomment-4954016396
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we have any cases where the `'` suffix on functions is used for things other than strictness? I’d expect `mergeAttrsList'` to be a strict variant, so maybe there’s a more obvious name here (though admittedly it seems hard to come up with a good one – reminds me of stable vs. unstable sorts a bit…).
