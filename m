From: "balintbarna" <balintbarna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tuxedo-drivers-6.16.9-4.12.2
Date: Sat, 11 Oct 2025 15:58:40 +0000
Message-ID: <447483.c3393447994@nixpkgs.nixlore.dev>
In-Reply-To: <447483@nixpkgs.nixlore.dev>
References: <447483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447483#issuecomment-3393447994
X-GitHub-Login: balintbarna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It could also be helpful to add an option `hardware.tuxedo-drivers.package` and then we can override it with the version from unstable or any specific nixpkgs commit if we want to.
