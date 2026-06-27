From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.getExe' in the Python module tree fails due to infinite recursion (involving isDerivation)
Date: Sat, 27 Jun 2026 13:50:31 +0000
Message-ID: <535642.c4818087401@nixpkgs.nixlore.dev>
In-Reply-To: <535642@nixpkgs.nixlore.dev>
References: <535642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535642#issuecomment-4818087401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> let 
>   argcomplete = lib.getExe' argcomplete "register-python-argcomplete";
> in

A let in is recursive, you need to name the assigned variable differently, maybe argcomplete'
