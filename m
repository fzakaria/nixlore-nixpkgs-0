From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] elmPackages: migrate easily doable packages from internal nodePackages
Date: Sun, 16 Nov 2025 12:09:38 +0000
Message-ID: <461751.c3538683619@nixpkgs.nixlore.dev>
In-Reply-To: <461751@nixpkgs.nixlore.dev>
References: <461751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461751#issuecomment-3538683619
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

binary files are mandatory and come from [elm2nix](https://github.com/cachix/elm2nix)

A potential improvement would be to have just a single one. They are snapshots of package metadata in registry in time. So single file would be enough for all packages. In fact very likely all of these are copies of each other.
