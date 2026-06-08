From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: enable strictDeps
Date: Mon, 08 Jun 2026 12:30:34 +0000
Message-ID: <529355.c4648996389@nixpkgs.nixlore.dev>
In-Reply-To: <529355@nixpkgs.nixlore.dev>
References: <529355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529355#issuecomment-4648996389
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also did some basic testing by running Emacs with my personal config [wonima][]:

```console
HOME=(mktemp -d) nix run github:jian-lin/wonima#emacs-pgtk --override-input nixpkgs ./.
```

[wonima]: https://github.com/jian-lin/wonima/
