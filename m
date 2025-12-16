From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: Make kernel builder a fixed-point helper
Date: Tue, 16 Dec 2025 16:22:34 +0000
Message-ID: <471118.rc2623939044@nixpkgs.nixlore.dev>
In-Reply-To: <471118.patch.7259a16bcb3b@nixpkgs.nixlore.dev>
References: <471118@nixpkgs.nixlore.dev> <471118.patch.7259a16bcb3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471118#discussion_r2623939044
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix

1. Dropping a custom overrider is most likely a breaking change. We need a release note and instructions on what to use instead.
2. The `<pkg>.overrideAttrs` for the result package hasn't been fully fixed yet, judging from what is inside the `excludeDrvArgNames`. We need to get it ready before deprecating the custom overrider.
