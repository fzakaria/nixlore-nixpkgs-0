From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: versionCheckHook: cannot set empty `versionCheckProgramArg`
Date: Wed, 25 Mar 2026 18:19:20 +0000
Message-ID: <503136.c4128772074@nixpkgs.nixlore.dev>
In-Reply-To: <503136@nixpkgs.nixlore.dev>
References: <503136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503136#issuecomment-4128772074
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > As the title says. Setting `versionCheckProgramArg = "";` or `versionCheckProgramArg = [ ];` will make the hook try the default `--version` and `--help` args instead of just without the args.
> 
> Why would you do that?

I'm assuming that there exists a program in which it doesn't have `--version` nor `--help` flags, and the only way to get the version printed is to call the executable without any arguments.
