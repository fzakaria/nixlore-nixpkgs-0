From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readium: init at 0.10.1
Date: Fri, 31 Jul 2026 00:51:52 +0000
Message-ID: <546525.c5137893930@nixpkgs.nixlore.dev>
In-Reply-To: <546525@nixpkgs.nixlore.dev>
References: <546525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546525#issuecomment-5137893930
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Not sure why it doesnt build on arm macos, I don't have hardware to tinker and figure out

Someone over at the [Nix on MacOS Matrix room](https://matrix.to/#/!lheuhImcToQZYTQTuI:nixos.org?via=nixos.org&via=matrix.org&via=nixos.dev) might be able to help you debug this if you ask nicely `:)`.  If MacOS support isn't that important to you (as the maintainer), it's not a requirement for adding the package (just change `lib.meta.platforms`).
