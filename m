From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cuda-modules: avoid unnecessary re-evaluations
Date: Wed, 19 Nov 2025 19:54:25 +0000
Message-ID: <462761.rc2543362716@nixpkgs.nixlore.dev>
In-Reply-To: <462761.patch.2b4578f6e26e@nixpkgs.nixlore.dev>
References: <462761@nixpkgs.nixlore.dev> <462761.patch.2b4578f6e26e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462761#discussion_r2543362716
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/backendStdenv/default.nix b/pkgs/development/cuda-modules/backendStdenv/default.nix

No reason to move it for the 1000th time in a row? Also it is, technically, a "package", albeit not a very useful one?
