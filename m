From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scx-loader: init scx-loader at 1.1.1
Date: Wed, 11 Feb 2026 15:31:18 +0000
Message-ID: <483360.c3885201129@nixpkgs.nixlore.dev>
In-Reply-To: <483360@nixpkgs.nixlore.dev>
References: <483360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483360#issuecomment-3885201129
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New packages must have a maintainer, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages. Also, one thing I previously missed, the package and service should be added in separate commits. The first commit should be the package since the service depends on it.

Other than that, this PR only needs a committer to review and merge it.
