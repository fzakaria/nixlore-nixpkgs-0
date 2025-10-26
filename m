From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vulnix: `ModuleNotFoundError: No module named 'zope.interface'`
Date: Sun, 26 Oct 2025 12:12:03 +0000
Message-ID: <455663.c3448465442@nixpkgs.nixlore.dev>
In-Reply-To: <455663@nixpkgs.nixlore.dev>
References: <455663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455663#issuecomment-3448465442
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try:
```shell
vulnix $(nix-instantiate '<nixpkgs>' --attr hello)
```
The path has to be a valid store path.
