From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdmtx: add dev & man output
Date: Mon, 26 Jan 2026 09:36:58 +0000
Message-ID: <482256.c3798660994@nixpkgs.nixlore.dev>
In-Reply-To: <482256@nixpkgs.nixlore.dev>
References: <482256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482256#issuecomment-3798660994
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The direct dependencies of `libdmtx` build with this patch:

```sh
nix build -Lf. python3.pkgs.pylibdmtx visp dmtx-utils
```

So I'm merging.
