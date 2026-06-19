From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.psycopg: move postgresql tests to passthru
Date: Fri, 19 Jun 2026 18:30:45 +0000
Message-ID: <531328.c4753912488@nixpkgs.nixlore.dev>
In-Reply-To: <531328@nixpkgs.nixlore.dev>
References: <531328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531328#issuecomment-4753912488
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get why you want this, I'm just not a fan. Python is unfortunately quite brittle, which is why we run the tests in the first place.
