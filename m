From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: fix webUISupport build for 0.26.x
Date: Tue, 30 Jun 2026 18:03:53 +0000
Message-ID: <521961.rc3500887289@nixpkgs.nixlore.dev>
In-Reply-To: <521961.patch.63a8845c28ed@nixpkgs.nixlore.dev>
References: <521961@nixpkgs.nixlore.dev> <521961.patch.63a8845c28ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521961#discussion_r3500887289
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix

I think it might make sense to resolve this build failure in a separate PR, that is easy to merge, to at least fix the package first before this PR tries to tackle the runtime SDK issue.
