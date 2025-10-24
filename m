From: "bemyak" <bemyak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: add plugin support
Date: Fri, 24 Oct 2025 11:28:24 +0000
Message-ID: <450849.c3442640364@nixpkgs.nixlore.dev>
In-Reply-To: <450849@nixpkgs.nixlore.dev>
References: <450849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450849#issuecomment-3442640364
X-GitHub-Login: bemyak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just trying to do:
```bash
❯ docker build .
docker: unknown command: docker buildx
```
on this image: https://github.com/cachix/devenv/blob/7c4644e9ec37148e4b8758fbd4fab1dc122e767a/containers/devenv/Dockerfile

Using the latest docker from nixpks-unstable with your patch [applied of top](https://codeberg.org/bemyak/nix/src/branch/main/flake.nix#L158-L161).

But maybe this is some local issue?
