From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corepack: fix build
Date: Tue, 03 Mar 2026 13:24:37 +0000
Message-ID: <496015.c3991072515@nixpkgs.nixlore.dev>
In-Reply-To: <496015@nixpkgs.nixlore.dev>
References: <496015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496015#issuecomment-3991072515
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it suggests otherwise, `nodejs-slim` having a `corepack`  output means that now you need to include `nodejs-slim.corepack` (or `pkgs.corepack`) if you want `corepack` in your path. Maybe it'd be worth updating the changelog to avoid the confusion
