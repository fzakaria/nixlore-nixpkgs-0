From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] throne: 1.0.8-unstable-2025-10-29 -> 1.0.13
Date: Sun, 04 Jan 2026 21:06:08 +0000
Message-ID: <475843.c3708425812@nixpkgs.nixlore.dev>
In-Reply-To: <475843@nixpkgs.nixlore.dev>
References: <475843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475843#issuecomment-3708425812
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version at the top doesn't appear because we're not setting `INPUT_VERSION` in our build.
https://github.com/throneproj/Throne/blob/3736fb418436e6b285f98f4d97a16e4206af7a3e/cmake/nkr.cmake#L2C23-L2C36

I did `env.INPUT_VERSION = finalAttrs.version;` and it works now.
