From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add new function that overrides possible args of drv
Date: Sat, 26 Jul 2025 10:08:04 +0000
Message-ID: <428540.r3057986866@nixpkgs.nixlore.dev>
In-Reply-To: <428540@nixpkgs.nixlore.dev>
References: <428540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428540#pullrequestreview-3057986866
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like an ok use case, and seems useful to generalize a bit. Keeps `lib` from growing even more functions that do very similar things.

For discoverability it'd be good to link docs back and forth with `callPackageWith`.
A link could also be added in the `.override` documentation in https://github.com/NixOS/nixpkgs/pull/428563
