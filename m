From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delve: unpin from go 1.25
Date: Wed, 10 Sep 2025 11:01:22 +0000
Message-ID: <441695.c3274440389@nixpkgs.nixlore.dev>
In-Reply-To: <441695@nixpkgs.nixlore.dev>
References: <441695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441695#issuecomment-3274440389
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixes [cachix/devenv#2138](https://github.com/cachix/devenv/issues/2138)

This does not really fix the issue, we will have the same problem when go 1.26 is released. The downstream project should still change their code to adapt to this.
