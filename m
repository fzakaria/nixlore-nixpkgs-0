From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: don't use `/tmp` as a temp directory
Date: Thu, 05 Mar 2026 20:33:23 +0000
Message-ID: <490281.c4007608616@nixpkgs.nixlore.dev>
In-Reply-To: <490281@nixpkgs.nixlore.dev>
References: <490281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490281#issuecomment-4007608616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, when not using the sandbox (i.e. on Darwin), this causes the build to fail if its temp directory (`/tmp/isabelle-`) has already been created by a previous build using a different build user. For example, this is the cause of [hydra.nixos.org/build/321069301](https://hydra.nixos.org/build/321069301).

sandbox solves that :)
