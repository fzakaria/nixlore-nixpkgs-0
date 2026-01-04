From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mealie: 3.5.0 -> 3.9.2
Date: Sun, 04 Jan 2026 12:27:57 +0000
Message-ID: <476826.c3708043759@nixpkgs.nixlore.dev>
In-Reply-To: <476826@nixpkgs.nixlore.dev>
References: <476826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476826#issuecomment-3708043759
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to add:
```
    substituteInPlace pyproject.toml \
     --replace-fail 'requires = ["setuptools==80.9.0"]' 'requires = ["setuptools"]'
```
in `postPatch`
