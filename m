From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] massif-visualizer: fix build with CMake 4
Date: Thu, 30 Oct 2025 18:31:35 +0000
Message-ID: <456231.c3469488945@nixpkgs.nixlore.dev>
In-Reply-To: <456231@nixpkgs.nixlore.dev>
References: <456231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456231#issuecomment-3469488945
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `x86_64-linux`
> ❌ 1 package failed to build:
> * massif-visualizer
>
> ### `aarch64-linux`
> ❌ 1 package failed to build:
> * massif-visualizer

Just for clarity, this PR fixes the massif-visualizer build itself, but the entire build fails because its dependencies are failing:

> To fix the `nix build .#massif-visualizer` evaluation, this PR needs to be stacked on top of https://github.com/NixOS/nixpkgs/pull/455240 and https://github.com/NixOS/nixpkgs/pull/456230.
