From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordlists: set pname and version
Date: Wed, 22 Jul 2026 19:21:41 +0000
Message-ID: <529112.rc3633154538@nixpkgs.nixlore.dev>
In-Reply-To: <529112.patch.54d51ba9a1f6@nixpkgs.nixlore.dev>
References: <529112@nixpkgs.nixlore.dev> <529112.patch.54d51ba9a1f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529112#discussion_r3633154538
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordlists/package.nix b/pkgs/by-name/wo/wordlists/package.nix

```suggestion
  version = lib.trivial.release;
```
