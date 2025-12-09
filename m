From: "andrew222651" <andrew222651@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pavucontrol: symbol lookup error
Date: Tue, 09 Dec 2025 01:25:27 +0000
Message-ID: <468644.c3629782189@nixpkgs.nixlore.dev>
In-Reply-To: <468644@nixpkgs.nixlore.dev>
References: <468644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468644#issuecomment-3629782189
X-GitHub-Login: andrew222651
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had
```
environment.variables.LD_LIBRARY_PATH = lib.makeLibraryPath [
      ...
      pkgs.glib
      ...
]
```
and removing this solved the problem. It must have been necessary to run some non-Nix executable.
