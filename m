From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meta.problems: detect stringy licenses
Date: Wed, 24 Jun 2026 20:59:44 +0000
Message-ID: <535025.c4793576276@nixpkgs.nixlore.dev>
In-Reply-To: <535025@nixpkgs.nixlore.dev>
References: <535025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535025#issuecomment-4793576276
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the opposite problem is true - this problem isn't running at all, because automatic problems are filtered based on handlers. If we were to add this, it would need to come with a change to `pkgs/top-level/config.nix`. _That's_ what would trigger the large performance regression.
