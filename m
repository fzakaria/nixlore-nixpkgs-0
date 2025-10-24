From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jportaudio: init at 0-unstable-2025-10-24
Date: Fri, 24 Oct 2025 10:01:12 +0000
Message-ID: <439674.rc2459626179@nixpkgs.nixlore.dev>
In-Reply-To: <439674.rc2459154452@nixpkgs.nixlore.dev>
References: <439674@nixpkgs.nixlore.dev> <439674.rc2459154452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439674#discussion_r2459626179
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portaudio-java/package.nix b/pkgs/by-name/po/portaudio-java/package.nix

Unless there is a valid reason to build the .jar file as well, gradle shouldn't be needed at all. Only building the libjportaudio.so file will suffice for beatoraja and lr2oraja.
