From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresqlPackages.anonymizer: 2.4.1 -> 3.2.2
Date: Thu, 24 Sep 2026 11:23:19 +0000
Message-ID: <566457.c5813101252@nixpkgs.nixlore.dev>
In-Reply-To: <566457@nixpkgs.nixlore.dev>
References: <566457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566457#issuecomment-5813101252
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good, thank you.

My only concern is this failure
postgresql15Packages.anonymizer.tests

This is the only one that doesnt look normal, I'm understanding that the others are just due to postgres 19 not being supported.
If you have ideas about how to fix the 15 failures those are welcome.
Otherwise we can merge
