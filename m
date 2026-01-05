From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cygwin: add a system builder with a working nix
Date: Mon, 05 Jan 2026 20:48:54 +0000
Message-ID: <447520.c3712034743@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520#issuecomment-3712034743
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jchan-legendpower I've been iterating on the install instructions as I've been pushing changes, so could you try:

```
nix build -f nixos config.system.cygwin.tarball -I nixos-config=./cygwin-system.nix
```

in the root of latest (6f0d318)?  That's building for me on linux.
