From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] tcl*: enable strictDeps and structuredAttrs, modernize
Date: Mon, 17 Aug 2026 11:37:41 +0000
Message-ID: <551143.c5315523079@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143#issuecomment-5315523079
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to include https://github.com/NixOS/nixpkgs/pull/552708 , so the commits explicitly adding `__structuredAttrs = true;` to the setup hooks have been dropped.

I'm going to run a new `nixpkgs-review` - @fgaz are you okay with this being merged (if no new issues turn up) or do you want me to change / check some additional things?
