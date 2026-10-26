From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.hiprt: fix build failure
Date: Mon, 26 Oct 2026 18:14:43 +0000
Message-ID: <576039.c6423846399@nixpkgs.nixlore.dev>
In-Reply-To: <576039@nixpkgs.nixlore.dev>
References: <576039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576039#issuecomment-6423846399
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


>     * only Blender relies on `hiprt` in `nixpkgs`. nothing internal to ROCM does

Even Blender doesn't use `hiprt` in nixpkgs anymore.
I think upstream only supports hiprt v2. The support for the newer version was supposed to happen in Blender v5 but the last time I checked it was not merged yet.
