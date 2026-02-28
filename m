From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bogofilter: split into bogofilter-db and bogofilter-sqlite; fix bogoupgrade
Date: Sat, 28 Feb 2026 19:48:56 +0000
Message-ID: <486691.c3977652386@nixpkgs.nixlore.dev>
In-Reply-To: <486691@nixpkgs.nixlore.dev>
References: <486691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486691#issuecomment-3977652386
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 done.

I also fixed bogoupgrade by adding a dependency on `perl`, and removed it bogoupgrade from non-Berkley DB builds as it can ONLY be used to upgrade Berkley DB databases. I'm happy to split this into a separate PR if it makes things easier to review.
