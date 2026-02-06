From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.globus-sdk: 3.63.0 -> 4.3.1
Date: Fri, 06 Feb 2026 09:23:09 +0000
Message-ID: <448486.rc2773108671@nixpkgs.nixlore.dev>
In-Reply-To: <448486.patch.99f256e1e41d@nixpkgs.nixlore.dev>
References: <448486@nixpkgs.nixlore.dev> <448486.patch.99f256e1e41d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448486#discussion_r2773108671
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/globus-sdk/default.nix b/pkgs/development/python-modules/globus-sdk/default.nix

```suggestion
  __darwinAllowLocalNetworking = true;

```

Adding this will solve the darwin build error.
