From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: read system config from /etc on Darwin
Date: Thu, 08 Oct 2026 16:15:34 +0000
Message-ID: <571580.c6064169898@nixpkgs.nixlore.dev>
In-Reply-To: <571580@nixpkgs.nixlore.dev>
References: <571580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571580#issuecomment-6064169898
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git` is a [release-critical package](https://github.com/NixOS/nixpkgs/blob/6fe854f0a3933f9e4b7af9f2ced715476c981f3a/pkgs/top-level/release.nix#L126), and changes to it will be blocked in 4 days. IMO it would be better to go for 27.05 on this
