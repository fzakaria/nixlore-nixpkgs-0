From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: versionCheckHook: cannot set empty `versionCheckProgramArg`
Date: Wed, 25 Mar 2026 13:25:35 +0000
Message-ID: <503136.c4126594995@nixpkgs.nixlore.dev>
In-Reply-To: <503136@nixpkgs.nixlore.dev>
References: <503136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503136#issuecomment-4126594995
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As the title says. Setting `versionCheckProgramArg = "";` or `versionCheckProgramArg = [ ];` will make the hook try the default `--version` and `--help` args instead of just without the args.

Why would you do that?

> Actually I don't really understand what the purpose of separating `versionCheckProgram` and `versionCheckProgramArg` into two arguments is. I think `versionCheckProgram = "${placeholder "out"}/bin/foo --version";` or `versionCheckProgram = [ "${placeholder "out"}/bin/foo" "--version" ];` is better.

I agree. And unfortunately it'll take too much effort to change that now :/.
