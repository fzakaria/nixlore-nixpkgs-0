From: "bglgwyng" <bglgwyng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: fix webUISupport build for 0.26.x
Date: Fri, 03 Jul 2026 03:14:53 +0000
Message-ID: <521961.rc3517258500@nixpkgs.nixlore.dev>
In-Reply-To: <521961.rc3500887289@nixpkgs.nixlore.dev>
References: <521961@nixpkgs.nixlore.dev> <521961.rc3500887289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521961#discussion_r3517258500
X-GitHub-Login: bglgwyng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix

As far as I remember, the first commit wasn’t enough, and adding `lld` to `PATH` was necessary to make it actually work. I’ve also lost context by now, so please feel free to handle this in whatever way makes the most sense.
