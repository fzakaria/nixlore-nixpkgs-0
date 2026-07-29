From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river: 0.4.5 -> 0.4.6; modernize
Date: Wed, 29 Jul 2026 23:30:41 +0000
Message-ID: <547238.c5124447891@nixpkgs.nixlore.dev>
In-Reply-To: <547238@nixpkgs.nixlore.dev>
References: <547238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547238#issuecomment-5124447891
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait, just noticed I still used `lib.optional` not `lib.optionals`, still seems to build fine. Should I switch to `lib.optionals`?

EDIT: ah I think I get it, build could probably break if I tried enabling those optionals.
