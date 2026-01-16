From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpp: fix build with GCC 15
Date: Fri, 16 Jan 2026 23:06:24 +0000
Message-ID: <479794.c3762170815@nixpkgs.nixlore.dev>
In-Reply-To: <479794@nixpkgs.nixlore.dev>
References: <479794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479794#issuecomment-3762170815
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On further testing this was actually caused by #475479, the package builds fine as-is with `.override {stdenv = gcc14Stdenv;}`.
