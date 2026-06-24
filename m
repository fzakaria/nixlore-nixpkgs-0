From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plugin-playground: init at 1.0-pre
Date: Wed, 24 Jun 2026 02:00:35 +0000
Message-ID: <534452.rc3464090369@nixpkgs.nixlore.dev>
In-Reply-To: <534452.rc3462348724@nixpkgs.nixlore.dev>
References: <534452@nixpkgs.nixlore.dev> <534452.rc3462348724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534452#discussion_r3464090369
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plugin-playground/package.nix b/pkgs/by-name/pl/plugin-playground/package.nix

For upstream Plugin Playground, it doesn't use rust. 
Plugin Playground is a C++/CMake project and doesn't actually have a Cargo.lock, so I was thinking we have to vendor the lockfile from its slintSrc dependency to let Nix pre-fetch the Rust crates like slint from crates.io, for the offline sandbox build. the merge checks runner was giving me an error which I don't recall what it said. But now it doesn't complain?
