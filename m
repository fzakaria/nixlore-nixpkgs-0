From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lctime: 0.0.26 -> 0.0.27
Date: Tue, 16 Dec 2025 19:28:10 +0000
Message-ID: <471226.r3584635493@nixpkgs.nixlore.dev>
In-Reply-To: <471226@nixpkgs.nixlore.dev>
References: <471226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471226#pullrequestreview-3584635493
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lctime is currently [failing on darwin](https://hydra.nixos.org/job/nixpkgs/unstable/lctime.aarch64-darwin) because of a dependency issue, so it shouldn't block this.

Note that from the [release diff](https://codeberg.org/librecell/lctime/compare/0.0.26...0.0.27), `matplotlib` has been moved to be an optional dependency. Can someone quickly do that here or should I create a new PR?

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
