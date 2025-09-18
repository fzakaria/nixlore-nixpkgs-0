From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-runner: 11.0.0 -> 11.1.0
Date: Thu, 18 Sep 2025 13:25:30 +0000
Message-ID: <444025.c3307447004@nixpkgs.nixlore.dev>
In-Reply-To: <444025@nixpkgs.nixlore.dev>
References: <444025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444025#issuecomment-3307447004
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, the darwin build is failing on master as well. It appears the package builds fine, but the checks fail. If we want to offer this package for darwin, we could skip the checks, but it seems upstream should support this platform as they're pretty close to doing so.
