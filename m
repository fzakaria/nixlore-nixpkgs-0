From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb: 1.3.5 -> 1.3.6
Date: Fri, 12 Dec 2025 03:30:38 +0000
Message-ID: <469975.rc2612799951@nixpkgs.nixlore.dev>
In-Reply-To: <469975.patch.fadcefac50e6@nixpkgs.nixlore.dev>
References: <469975@nixpkgs.nixlore.dev> <469975.patch.fadcefac50e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469975#discussion_r2612799951
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix

```suggestion
    "test_ssl_self_signed"
    
    # https://github.com/chroma-core/chroma/issues/6029
    "test_embedding_function_config_roundtrip"
```
