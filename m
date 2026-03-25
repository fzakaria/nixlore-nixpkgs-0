From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradia: fix patch for blueprint-compiler 0.20.4
Date: Wed, 25 Mar 2026 13:46:24 +0000
Message-ID: <502830.c4126748943@nixpkgs.nixlore.dev>
In-Reply-To: <502830@nixpkgs.nixlore.dev>
References: <502830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502830#issuecomment-4126748943
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though in the future you might want to use [`fetchpatch2`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches), though this patch is simple enough it could've been a `substituteInPlace`, so I'll give it a pass for now 😅
