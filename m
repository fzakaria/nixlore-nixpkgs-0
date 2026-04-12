From: "wq9578" <wq9578@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: squashfsTools: fails to build
Date: Sun, 12 Apr 2026 22:00:51 +0000
Message-ID: <509294.c4232833048@nixpkgs.nixlore.dev>
In-Reply-To: <509294@nixpkgs.nixlore.dev>
References: <509294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509294#issuecomment-4232833048
X-GitHub-Login: wq9578
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * You claim you're on stable, but stable only has version 4.7.4, not 4.7.5

Sorry, my mistake. Obviously I'm on unstable:

```
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin.url = "github:nix-darwin/nix-darwin/master";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
  };
```

> Have you tried bumping your nixpkgs revision?

How can I do that?
