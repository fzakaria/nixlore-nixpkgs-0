From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.metal-toolchain: init at 32023.921
Date: Mon, 19 Oct 2026 15:23:42 +0000
Message-ID: <556193.c6270812404@nixpkgs.nixlore.dev>
In-Reply-To: <556193@nixpkgs.nixlore.dev>
References: <556193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556193#issuecomment-6270812404
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I did some reverse engineering using REA (#574658) and I have been able to get both a build and an update script that do not depend on local Apple software or hardware. Consequently, the package file moved under `pkgs/os-specific/darwin/by-name` and it is versioned independently of its XCode build version
