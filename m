From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgba: fix cmake 4 for mgba
Date: Wed, 08 Oct 2025 14:53:19 +0000
Message-ID: <449851.c3381948292@nixpkgs.nixlore.dev>
In-Reply-To: <449851@nixpkgs.nixlore.dev>
References: <449851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449851#issuecomment-3381948292
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, here's a better way: instead of a version bump, just add a CMake flag `"-DCMAKE_POLICY_VERSION_MINIMUM=3.10"` (or, to be consistent with an existing Nixified one, `(lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")`)
