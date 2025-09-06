From: "transcaffeine" <transcaffeine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-25.05] python3Packages.django_5_2
Date: Sat, 06 Sep 2025 07:47:29 +0000
Message-ID: <440425.c3261534760@nixpkgs.nixlore.dev>
In-Reply-To: <440425@nixpkgs.nixlore.dev>
References: <440425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440425#issuecomment-3261534760
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The motivation is that currently netbox is stuck on 4.2.9 on 25.05 due to needing django 5.2: https://github.com/NixOS/nixpkgs/pull/432472
