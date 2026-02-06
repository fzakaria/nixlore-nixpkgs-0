From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Fri, 06 Feb 2026 07:36:15 +0000
Message-ID: <452275.rc2772737230@nixpkgs.nixlore.dev>
In-Reply-To: <452275.patch.95dd21fe6f80@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev> <452275.patch.95dd21fe6f80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#discussion_r2772737230
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evil-helix/package.nix b/pkgs/by-name/ev/evil-helix/package.nix

```suggestion
    HELIX_DEFAULT_RUNTIME = helix.runtime;
```

Isnt it better to do this to keep in sync with the main helix package?
