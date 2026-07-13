From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers: add kacper-uminski, pyml: 20231101 -> 20250807, infer: init at 1.3.0, codechecker: 6.24.0 -> 6.28.0
Date: Mon, 13 Jul 2026 15:31:07 +0000
Message-ID: <535237.c4959665927@nixpkgs.nixlore.dev>
In-Reply-To: <535237@nixpkgs.nixlore.dev>
References: <535237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535237#issuecomment-4959665927
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems pyml was flaky:
```
┃        > /nix/store/2c1sk0dbigw6pa5x0wdw8sw5wf2ygd3r-python3.14-ipython-9.14.0/lib/python3.14/site-packages/IPython/paths.py:66: UserWarning: IPython parent '/homeless-she…
┃        >   warn("IPython parent '{0}' is not a writable location,"
```
