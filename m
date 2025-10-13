From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: copy signatures into container
Date: Mon, 13 Oct 2025 21:58:09 +0000
Message-ID: <427694.c3399179943@nixpkgs.nixlore.dev>
In-Reply-To: <427694@nixpkgs.nixlore.dev>
References: <427694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427694#issuecomment-3399179943
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do I rebuild the NixOS/nix container to do that verification?

checkout the nixos/nix repo, subsequent invocations of the following should reveal the same image digest. We decided to have this as a feature flag, because of the unknown facts about the building system and their state which signatures are present

```
nix build ".#dockerImage"
```
