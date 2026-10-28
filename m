From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: fix unittest progress output exceeding Hydra log limit
Date: Wed, 28 Oct 2026 22:29:33 +0000
Message-ID: <579992.rc4406759059@nixpkgs.nixlore.dev>
In-Reply-To: <579992.patch.21deba1e09b3@nixpkgs.nixlore.dev>
References: <579992@nixpkgs.nixlore.dev> <579992.patch.21deba1e09b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579992#discussion_r4406759059
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckdb/package.nix b/pkgs/by-name/du/duckdb/package.nix

```suggestion
];
```
feel free to drop this, then; i added this in an attempt to fix this issue, but this seems to have been the wrong solution. this pr seems like a much more correct solution (though i have no opinion on upgrade vs patch).

edit: i mean the entire isGNU + CMAKE_CXX_FLAGS block, github is rendering this wrong.
