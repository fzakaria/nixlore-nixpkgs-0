From: "MiggL" <MiggL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lessc: prune deps before installing
Date: Fri, 06 Nov 2026 10:07:04 +0000
Message-ID: <576676.c6682340388@nixpkgs.nixlore.dev>
In-Reply-To: <576676@nixpkgs.nixlore.dev>
References: <576676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576676#issuecomment-6682340388
X-GitHub-Login: MiggL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removed the less plugin(s). Specifically `less-plugin-clean-css`.

Using the commit before this one (28cd181ee3d6edec20c6ed23c9d52782062b7637), I can just do `lessc main.less --clean-css main.min.css`, but setting my nix rev to this commit (c6d7799f1829b61e7ab08e13a0741c33d2cb2aa8) or later, I get

```
Unable to load plugin clean-css please make sure that it is installed under or at the same level as less
```

How can I use `less-plugin-clean-css` within a Nix derivation now?
