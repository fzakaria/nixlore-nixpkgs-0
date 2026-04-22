From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] virtualbox: 7.2.6 -> 7.2.8
Date: Wed, 22 Apr 2026 16:04:11 +0000
Message-ID: <512148.c4297861225@nixpkgs.nixlore.dev>
In-Reply-To: <512148@nixpkgs.nixlore.dev>
References: <512148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512148#issuecomment-4297861225
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding `linuxKernel.packages.linux_5_10.virtualboxGuestAdditions` failing on `aarch64-linux`, it appears that it is also broken on `nixos-unstable`, so not a build failure introduced by this PR.
