From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sylkserver: init at 6.5.0
Date: Tue, 12 Aug 2025 22:06:42 +0000
Message-ID: <431317.r3113030335@nixpkgs.nixlore.dev>
In-Reply-To: <431317@nixpkgs.nixlore.dev>
References: <431317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431317#pullrequestreview-3113030335
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

~~Maybe you can consider adding `pkgs/by-name/sy/sylkserver/package.nix` with:~~
```nix
{ python3Packages }: with python3Packages; toPythonApplication sylkserver
```

EDIT: my bad, you already declared it as a top-level package.

Reviewed-by: GaetanLepage <GaetanLepage@users.noreply.github.com>
