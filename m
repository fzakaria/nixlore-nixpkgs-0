From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{numpy-typing-compat,optype}: relax requirement on uv_build
Date: Mon, 09 Nov 2026 00:27:29 +0000
Message-ID: <582437.r5820427808@nixpkgs.nixlore.dev>
In-Reply-To: <582437@nixpkgs.nixlore.dev>
References: <582437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582437#pullrequestreview-5820427808
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you set
```
pythonRelaxDeps = ["uv_build"];
```
instead?

See https://nixos.org/manual/nixpkgs/unstable/#using-pythonrelaxdepshook
