From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fetch distros at build time
Date: Mon, 20 Apr 2026 00:10:11 +0000
Message-ID: <507728.c4277140070@nixpkgs.nixlore.dev>
In-Reply-To: <507728@nixpkgs.nixlore.dev>
References: <507728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507728#issuecomment-4277140070
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure if related but openasar recently added some stuff relating to 2 options `USE_RUST_BSPATCH` and `USE_NEW_UPDATER`, are those helpful in any way? https://github.com/GooseMod/OpenAsar/commit/7809a0d35d5891e83ff563643e6610cf28e4f235

We already modify discord settings.json by default to block updates. If these are useful we can extend it further to also mess with those.
