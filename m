From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: add accelerators
Date: Wed, 14 Oct 2026 16:53:21 +0000
Message-ID: <573890.rc4273730461@nixpkgs.nixlore.dev>
In-Reply-To: <573890.patch.37520f03460c@nixpkgs.nixlore.dev>
References: <573890@nixpkgs.nixlore.dev> <573890.patch.37520f03460c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573890#discussion_r4273730461
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix

> One reason being that it’s possible for a target platform to actually have any number of them at the same time and a user may want to prioritize them (ex. a desktop with both Intel iGPU and an Nvidia external GPU: both LevelZero and Cuda are available, but you’d want to prioritize Cuda).

👍🏿 they're two separate problems: describing what the platform supports, and configuring what device/subset of devices we target in the specific derivation. And it doesn't help that we might be building multiple targets within a single derivation
