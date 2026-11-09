From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datafusion: 54.0.0 -> 55.0.0
Date: Mon, 09 Nov 2026 10:22:35 +0000
Message-ID: <574044.r5824501460@nixpkgs.nixlore.dev>
In-Reply-To: <574044@nixpkgs.nixlore.dev>
References: <574044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574044#pullrequestreview-5824501460
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This breaks `rerun-sdk`:
```
ImportError: Incompatible DataFusion table provider major version 54; expec...
```
