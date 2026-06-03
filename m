From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune_3: 3.21.1 -> 3.24.0
Date: Wed, 03 Jun 2026 12:14:35 +0000
Message-ID: <525323.c4612185330@nixpkgs.nixlore.dev>
In-Reply-To: <525323@nixpkgs.nixlore.dev>
References: <525323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525323#issuecomment-4612185330
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here you can explore build logs: https://github.com/rocq-community/coq-nix-toolbox/pull/468

With 3.22, coq-elpi 2.6.0 fails:

~~~
File "./theories/elpi.v", line 3, characters 0-35:
Error:
System error: "/build/source/_build/install/default/lib/rocq-elpi/elpi/elpi_plugin.cmxs: No such file or directory"
~~~

and so does stalmark-tactic-8.20:
~~~
Error: Can't find file stal.cmxs on loadpath.
~~~

No additional regressions with 3.23.

With 3.24, nothing succeeds.
