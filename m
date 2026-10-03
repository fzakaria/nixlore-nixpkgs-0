From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pymorphy2: remove dependence on pkg_resources
Date: Sat, 03 Oct 2026 17:41:12 +0000
Message-ID: <567326.r5401913837@nixpkgs.nixlore.dev>
In-Reply-To: <567326@nixpkgs.nixlore.dev>
References: <567326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567326#pullrequestreview-5401913837
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rather than brittle bespoke patching, wouldn't it be easier to use `pkg-resources-backport`?
