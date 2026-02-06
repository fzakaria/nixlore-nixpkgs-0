From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.xcode*: set pname and version
Date: Fri, 06 Feb 2026 14:14:54 +0000
Message-ID: <487437.r3763356706@nixpkgs.nixlore.dev>
In-Reply-To: <487437@nixpkgs.nixlore.dev>
References: <487437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487437#pullrequestreview-3763356706
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Not happy about this, but currently the best option we have without doing changes to `requireFile`  (Should probably be refactored to use `lib.extendMkDerivation`), but it's also already done with `meta`.

Reviewed-by: jopejoe1 <jopejoe1@users.noreply.github.com>
