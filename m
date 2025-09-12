From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaction: 2.1.2 -> 2.2.0
Date: Fri, 12 Sep 2025 18:46:29 +0000
Message-ID: <432101.c3286462996@nixpkgs.nixlore.dev>
In-Reply-To: <432101@nixpkgs.nixlore.dev>
References: <432101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432101#issuecomment-3286462996
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test that failed is a time-based one. I believe it should just be deactivated, because it'll fail if host is not responsive enough, which seems to be often for Hydra's darwin hosts.
