From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ci: typecheck github-script code
Date: Sun, 01 Feb 2026 14:54:16 +0000
Message-ID: <485846.rc2751327372@nixpkgs.nixlore.dev>
In-Reply-To: <485846.patch.3f1f60cd8d16@nixpkgs.nixlore.dev>
References: <485846@nixpkgs.nixlore.dev> <485846.patch.3f1f60cd8d16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485846#discussion_r2751327372
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/supportedBranches.js b/ci/supportedBranches.js

```suggestion
#!nix-shell -i node -p nodejs_24
```
