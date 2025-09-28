From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mealie: 3.1.2 -> 3.2.1
Date: Sun, 28 Sep 2025 13:12:31 +0000
Message-ID: <446602.c3343320392@nixpkgs.nixlore.dev>
In-Reply-To: <446602@nixpkgs.nixlore.dev>
References: <446602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446602#issuecomment-3343320392
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qweered not bumping to 3.3.0 due to the following error:

```
       > [4/4] Building fresh packages...
       > error /build/frontend/node_modules/unrs-resolver: Command failed.
       > Exit code: 127
       > Command: napi-postinstall unrs-resolver 1.11.1 check
       > Arguments:
       > Directory: /build/frontend/node_modules/unrs-resolver
       > Output:
       > /bin/sh: napi-postinstall: not found
       > info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
```

Will leave to a later PR.
