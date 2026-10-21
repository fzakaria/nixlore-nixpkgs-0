From: "xu-cheng" <xu-cheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2026-111943 | eMudhra Intermediate CA Compromise tracking issue
Date: Wed, 21 Oct 2026 17:52:39 +0000
Message-ID: <576485.c6322770127@nixpkgs.nixlore.dev>
In-Reply-To: <576485@nixpkgs.nixlore.dev>
References: <576485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576485#issuecomment-6322770127
X-GitHub-Login: xu-cheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, it seems that the latest official docker images still remain unpatched for this vulnerability. You can reproduce the problem using the following command:

```
podman run --rm  docker.io/nixos/nix:latest nix-shell -p curl --run "curl https://dv-g3b-emudhra.we-have-a-problem.com/"
```
