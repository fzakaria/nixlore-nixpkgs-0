From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05]: nixos/slurm: remove mysql/InnoDB tuning settings, unbreak test
Date: Wed, 13 Aug 2025 20:06:48 +0000
Message-ID: <432790.c3185520708@nixpkgs.nixlore.dev>
In-Reply-To: <432790@nixpkgs.nixlore.dev>
References: <432790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432790#issuecomment-3185520708
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That didn't work out the first time, ofborg had internal problems. Let's try again.

@ofborg build slurm
@ofborg test slurm
