From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kgraphviewer: fix build with CMake 4
Date: Thu, 30 Oct 2025 18:34:17 +0000
Message-ID: <456230.c3469505550@nixpkgs.nixlore.dev>
In-Reply-To: <456230@nixpkgs.nixlore.dev>
References: <456230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456230#issuecomment-3469505550
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for clarity, this PR fixes the kgraphviewer build itself, but the massif-visualizer build fails because its dependencies are failing:

> To fix the `nix build .#massif-visualizer` evaluation, this PR needs to be stacked on top of https://github.com/NixOS/nixpkgs/pull/455240 and https://github.com/NixOS/nixpkgs/pull/456230.
>
> -- https://github.com/NixOS/nixpkgs/pull/456231#issue-3557401174
