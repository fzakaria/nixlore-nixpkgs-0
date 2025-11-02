From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: fix build
Date: Sun, 02 Nov 2025 21:23:29 +0000
Message-ID: <457872.c3478380382@nixpkgs.nixlore.dev>
In-Reply-To: <457872@nixpkgs.nixlore.dev>
References: <457872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457872#issuecomment-3478380382
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please have a look at #445447 for the preferred ways to fix this.

I've opted for the last option, given that many dependencies get broken if I go with the `substituteInPlace`. I'll still try to make it work in a automated way (maybe bulk sed or bulk `substituteInPlace` will do).

will also check if a upstream fix is possible with @yrashk
