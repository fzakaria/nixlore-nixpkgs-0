From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.google-cloud-core: 2.5.0 -> 2.8.0, adopt
Date: Mon, 07 Dec 2026 22:15:17 +0000
Message-ID: <595880.c7497829872@nixpkgs.nixlore.dev>
In-Reply-To: <595880@nixpkgs.nixlore.dev>
References: <595880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595880#issuecomment-7497829872
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth I looked at the other migrations and they've all gone to PyPi due to us not having an updater that can handle this monorepo reliably. I'll back-migrate this to PyPi and look into grpc.


P.S. This monorepo is jus too busy for our usual tools. I'm going to focus on getting monorepo updates to work in these extreme cases, ideally before 27.05.
