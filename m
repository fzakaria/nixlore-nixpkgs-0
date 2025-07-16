From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk8: disable structuredAttrs
Date: Wed, 16 Jul 2025 12:08:44 +0000
Message-ID: <425561.c3078284782@nixpkgs.nixlore.dev>
In-Reply-To: <425561@nixpkgs.nixlore.dev>
References: <425561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425561#issuecomment-3078284782
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we could revert this and swap the `outputs` around [here](https://github.com/K900/nixpkgs/blob/3586f415fff32b9f6b4a182c3164123fe8bb77ba/pkgs/development/compilers/openjdk/generic.nix#L139-L145)? I guess that's only a band-aid for the quite frankly spooky `postFixup` code...
