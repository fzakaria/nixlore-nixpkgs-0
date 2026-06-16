From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Typos in derivation attribute names
Date: Tue, 16 Jun 2026 20:23:23 +0000
Message-ID: <532401.c4723204478@nixpkgs.nixlore.dev>
In-Reply-To: <532401@nixpkgs.nixlore.dev>
References: <532401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532401#issuecomment-4723204478
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `python3Packages.jug` (using `dependenciesk`) seems to be in a dire state ...

```
CRITICAL:root:Could not import file 'jugfile.py' (error: [Errno 2] No such file or directory: 'jugfile.py')
Traceback (most recent call last):
  File "/nix/store/n65wmfv720wydjbg237yihzz7y6cq040-python3.13-jug-2.5.0/lib/python3.13/site-packages/jug/jug.py", line 101, in init
    with open(jugfile) as jfile:
         ~~~~^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: 'jugfile.py'
```
