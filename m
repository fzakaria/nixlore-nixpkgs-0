From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rns: workaround to add missing `lxmf` dependency
Date: Thu, 04 Jun 2026 19:26:15 +0000
Message-ID: <527964.c4625414246@nixpkgs.nixlore.dev>
In-Reply-To: <527964@nixpkgs.nixlore.dev>
References: <527964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527964#issuecomment-4625414246
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That feature is enabled by default in the configuration file, therefore rnsd cannot be started as-is in nixpkgs, the whole reason of this PR.
> 
> It is in fact not.

You were right, sorry for the confusion, I fixed the previous comments accordingly.

---

To summarize, the `discover_interface` flag is **not** enabled by default in the default `rnsd` config. However, that feature is quite convenient. In case you want to run `rnsd` with `discover_interface = Yes`, then it doesn't work in `nixpkgs` without this PR.
