From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mat4py: init at 0.6.0
Date: Wed, 22 Oct 2025 12:28:55 +0000
Message-ID: <454464.c3432119591@nixpkgs.nixlore.dev>
In-Reply-To: <454464@nixpkgs.nixlore.dev>
References: <454464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454464#issuecomment-3432119591
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the build result from GitHub, this package registers itself as a dependency named modelindex 

Do you mean pip list name show modelindex when packaged from github source . (BTW, i did not find a tag in https://github.com/paperswithcode/model-index)

```
[nix-shell:~/nixpkgs]$ nix-shell -I nixpkgs=./. -p "python3.withPackages (ps: [ps.model-index ps.pip])"
pip list
Package     Version
----------- -------
click       8.2.1
Markdown    3.9
model-index 0.1.11
ordered-set 4.1.0
pip         25.0.1
PyYAML      6.0.3
```
Not a problem for me when packaged from github source
