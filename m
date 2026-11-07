From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tantivy-go: fix build with system libs
Date: Sat, 07 Nov 2026 08:21:18 +0000
Message-ID: <584296.r5811038786@nixpkgs.nixlore.dev>
In-Reply-To: <584296@nixpkgs.nixlore.dev>
References: <584296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584296#pullrequestreview-5811038786
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The dependents now fail to build with `undefined reference to ZSTD_compress2`. Needs pkg-config and zstd in them as well. Could you fix this in this PR as well, please?
