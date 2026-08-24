From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] tcl*: enable strictDeps and structuredAttrs, modernize
Date: Mon, 24 Aug 2026 17:57:54 +0000
Message-ID: <551143.c5399244076@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143#issuecomment-5399244076
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gone through all the package outputs by hand and I've found a couple instances where the build succeeded but there were unpatched shell scripts in the output. I've added `bashNonInteractive` where necessary and I'll kick off a new `nixpkgs-review` to check if I didn't break anything else.
