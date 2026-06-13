From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcan: init at v1.1.1
Date: Sat, 13 Jun 2026 12:53:36 +0000
Message-ID: <531350.rc3407979461@nixpkgs.nixlore.dev>
In-Reply-To: <531350.patch.f674066c06f2@nixpkgs.nixlore.dev>
References: <531350@nixpkgs.nixlore.dev> <531350.patch.f674066c06f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531350#discussion_r3407979461
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcan/package.nix b/pkgs/by-name/gc/gcan/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-BVFKBizDSYsz46ESKCLN9jdcEhiYNxQGbG9LSkvNERo=";
> +
> +  passthru.tests.version = testers.testVersion { package = gcan; };
> +
> +  meta = {
> +    description = "Analyze, filter, and prune Nix GC roots (transitive closure size, age, location)";

```suggestion
    description = "Analyze, filter, and prune Nix GC roots";
```
[Be short.](https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes) maybe this parenthesis is just too much. If you want you could add a longDescription
