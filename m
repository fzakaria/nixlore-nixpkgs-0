From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libucontext: 1.3.3 -> 1.5
Date: Sat, 20 Dec 2025 14:18:05 +0000
Message-ID: <471451.c3677854994@nixpkgs.nixlore.dev>
In-Reply-To: <471451@nixpkgs.nixlore.dev>
References: <471451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471451#issuecomment-3677854994
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsStatic.lixPackageSets.{stable,latest,git}.lix` all build (including passing the test suite) here on `x86_64-linux`, so I assume the build failures were due to unrelated flakiness (possibly related to the git.lix.systems outages).
