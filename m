From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] debian-devscripts: Add missing dependencies
Date: Tue, 21 Apr 2026 19:41:15 +0000
Message-ID: <511906.c4291303277@nixpkgs.nixlore.dev>
In-Reply-To: <511906@nixpkgs.nixlore.dev>
References: <511906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511906#issuecomment-4291303277
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c `passthru.tests` are separate derivations: the updated main package will still build, while the failing test should get noticed by a maintainer who can determine which adjustments are needed.
