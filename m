From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupyterlab-execute-time:build from github source, fix build system
Date: Tue, 19 May 2026 14:48:31 +0000
Message-ID: <519888.c4488957250@nixpkgs.nixlore.dev>
In-Reply-To: <519888@nixpkgs.nixlore.dev>
References: <519888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519888#issuecomment-4488957250
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to work
https://github.com/user-attachments/assets/bff42706-31ab-4e12-a8a3-91a782b49394

tested with
```shell
nix-shell -I nixpkgs=./. -p 'python3.withPackages (ps: with ps; [jupyter jupyterlab-execute-time ])' --run 'jupyter notebook'
```
