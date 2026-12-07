From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix python shapely cross
Date: Mon, 07 Dec 2026 08:04:11 +0000
Message-ID: <598461.c7475736612@nixpkgs.nixlore.dev>
In-Reply-To: <598461@nixpkgs.nixlore.dev>
References: <598461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598461#issuecomment-7475736612
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also removed oldest-supported-numpy since it is not used anymore upstream.

I still see in `pyproject.toml`:

```toml
dependencies = [
    "numpy>=1.26",  # keep in sync with `min_numpy_runtime_version` in meson.build
]
```
Shouldn't numpy still appear in `dependencies`?
