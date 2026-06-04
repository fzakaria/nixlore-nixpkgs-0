From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rns: workaround to add missing `lxmf` dependency
Date: Thu, 04 Jun 2026 18:51:04 +0000
Message-ID: <527964.c4625162468@nixpkgs.nixlore.dev>
In-Reply-To: <527964@nixpkgs.nixlore.dev>
References: <527964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527964#issuecomment-4625162468
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should be fixed upstream (and then added in Nixpkgs).

Long story short: it is not possible to contribute to upstream package, the author has disabled all public interactions, for all his projects and repos, sadly.

It is not possible to implement your proposal:

1. `rnsd` requires implicitly `lxmf` (needed for the **Interface Auto Discovery** feature of `rnsd`), it is not in `setup.py`: https://github.com/markqvist/Reticulum/blob/master/setup.py
2. `lxmf` requires explcitly `rns` (https://github.com/markqvist/LXMF/blob/master/requirements.txt)
