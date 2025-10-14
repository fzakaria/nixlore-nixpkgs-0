From: "Xmister" <Xmister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coin3d: Fix cmake 4 build
Date: Tue, 14 Oct 2025 11:23:50 +0000
Message-ID: <451909.c3401323772@nixpkgs.nixlore.dev>
In-Reply-To: <451909@nixpkgs.nixlore.dev>
References: <451909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451909#issuecomment-3401323772
X-GitHub-Login: Xmister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> coin3d is not broken acording to `hydra-check coin3d`
> 
> `cmake_minimum_required(VERSION 3.0...3.31)` implies `CMAKE_POLICY_VERSION = 3.31` which is compatible with cmake4.
> 
> ref: https://cmake.org/cmake/help/latest/command/cmake_minimum_required.html

Right, I was using an earlier nixpkgs hash when it failed. Closing this.
