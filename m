From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 2026.07.0 -> 2026.08.1
Date: Sun, 13 Sep 2026 19:12:28 +0000
Message-ID: <552747.rc4000584248@nixpkgs.nixlore.dev>
In-Reply-To: <552747.patch.076d27e632c1@nixpkgs.nixlore.dev>
References: <552747@nixpkgs.nixlore.dev> <552747.patch.076d27e632c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552747#discussion_r4000584248
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neo4j/package.nix b/pkgs/by-name/ne/neo4j/package.nix
> @@ -12,11 +12,11 @@

```suggestion
openjdk25,
  which,
  gawk,
  bashNonInteractive,
}:
let
  java = openjdk25;
in
```
