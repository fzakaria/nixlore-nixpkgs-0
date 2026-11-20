From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tree-sitter-grammars: deduplicate shared grammar sources
Date: Fri, 20 Nov 2026 23:28:49 +0000
Message-ID: <590959.rc4648889322@nixpkgs.nixlore.dev>
In-Reply-To: <590959.patch.e5d4d057b4a9@nixpkgs.nixlore.dev>
References: <590959@nixpkgs.nixlore.dev> <590959.patch.e5d4d057b4a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590959#discussion_r4648889322
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix

```suggestion
  org-nvim = self.org;
```

I think we can simplify this as well since the license is the same as `org` on line 2134?
