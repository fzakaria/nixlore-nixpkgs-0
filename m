From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/docker-rootless: add option to autoprune on schedule
Date: Wed, 15 Oct 2025 15:30:14 +0000
Message-ID: <445757.c3407044567@nixpkgs.nixlore.dev>
In-Reply-To: <445757@nixpkgs.nixlore.dev>
References: <445757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445757#issuecomment-3407044567
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @acid-bong mentioned, the correct PR title would be "nixos/docker-rootless: add option to autoprune on schedule". This would also be the title for the commit in the PR.

Also, one thing I'm noticing is that most of this code is duplicated from the `docker.nix` module. Is there a way we could maybe reuse some of the code?
