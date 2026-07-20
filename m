From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] afew: 3.0.1 -> 4.0.1
Date: Mon, 20 Jul 2026 04:50:15 +0000
Message-ID: <541691.c5018893766@nixpkgs.nixlore.dev>
In-Reply-To: <541691@nixpkgs.nixlore.dev>
References: <541691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541691#issuecomment-5018893766
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda @flokli did you test this, did it work for you?

I get an exception that the module afew.version can not be found:

~~~console
$ nix run nixpkgs/master#afew -- --version
Traceback (most recent call last):
  File "/nix/store/mkdw047dmy7ipd1g1pqyrjhp29ldasna-afew-4.0.1/bin/.afew-wrapped", line 6, in <module>
    from afew.commands import main
  File "/nix/store/mkdw047dmy7ipd1g1pqyrjhp29ldasna-afew-4.0.1/lib/python3.14/site-packages/afew/commands.py", line 16, in <module>
    from afew.version import version
ModuleNotFoundError: No module named 'afew.version'
~~~

I think I did not get this exception with my version of this pr updating to 4.0.0
