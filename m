From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yyjson: fix pkg-config paths
Date: Fri, 21 Aug 2026 17:29:11 +0000
Message-ID: <555142.r4995815418@nixpkgs.nixlore.dev>
In-Reply-To: <555142@nixpkgs.nixlore.dev>
References: <555142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555142#pullrequestreview-4995815418
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
[sigmanificient@Sigmachine:/build]$ pkg-config --libs yyjson
-L/nix/store/1r3r3icgwzy6l0nplxf9pnm2d38psr90-yyjson-0.12.0/lib -lyyjson

[sigmanificient@Sigmachine:/build]$ pkg-config --cflags yyjson
-I/nix/store/1r3r3icgwzy6l0nplxf9pnm2d38psr90-yyjson-0.12.0/include
```

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
