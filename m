From: "catuhana" <catuhana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] at-spi2-core: 2.58.2 -> 2.58.3
Date: Sun, 18 Jan 2026 13:04:48 +0000
Message-ID: <481300.c3765270216@nixpkgs.nixlore.dev>
In-Reply-To: <481300@nixpkgs.nixlore.dev>
References: <481300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481300#issuecomment-3765270216
X-GitHub-Login: catuhana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, `at-spi2-core/package.nix` is still using `rec {}` instead of `(finalAttrs: {})`. Should I handle that in this PR or create a new one?
