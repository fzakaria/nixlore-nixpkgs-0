From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: make tree-sitter-grammars an overridable scope
Date: Wed, 01 Jul 2026 13:15:28 +0000
Message-ID: <537058.r4609288831@nixpkgs.nixlore.dev>
In-Reply-To: <537058@nixpkgs.nixlore.dev>
References: <537058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537058#pullrequestreview-4609288831
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I like this, I wish it had been already here when I packages helix's grammars, happy to see that someone implemented it!
No derivations are rebuilt so we are sure that it wouldn't cause any harm to grammars consumers, in my opinion it's already good enough to be merged and further adjustments can be done in separate PRs.

Reviewed-by: aciceri <aciceri@users.noreply.github.com>
