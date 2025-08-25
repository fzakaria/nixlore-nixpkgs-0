From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.wsgitools: include missing module (fix build)
Date: Mon, 25 Aug 2025 08:47:00 +0000
Message-ID: <432011.c3219378653@nixpkgs.nixlore.dev>
In-Reply-To: <432011@nixpkgs.nixlore.dev>
References: <432011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432011#issuecomment-3219378653
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mostly done in #434173. I guess the incorrect `pythonAtLeast` condition doesn't hurt anyone as python will prefer the builtin over 3rd party modules anyway
