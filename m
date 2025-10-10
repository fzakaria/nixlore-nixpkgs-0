From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.meta.pyrefly: init at 0.36.2
Date: Fri, 10 Oct 2025 07:20:55 +0000
Message-ID: <450445.c3388612381@nixpkgs.nixlore.dev>
In-Reply-To: <450445@nixpkgs.nixlore.dev>
References: <450445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450445#issuecomment-3388612381
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm thats interesting,
```
error: hash mismatch in fixed-output derivation '/nix/store/pnd0yqv7w3apa14fijaw5482dk338vvr-meta-pyrefly.zip.drv':
         specified: sha256-UWOUB/Lz0F/pq/Eo9+r3mnrYzhKkiCSujj9Tm1EYhcU=
            got:    sha256-w8D86OrPmxFA4dhShvaFpIbjE49TGoEOSHancwfEklI=
```
what's also interesting is that I was able to build that package locally without any issues.
https://github.com/user-attachments/assets/8a8d6fcc-948e-43d8-a8f0-b92b569efaf2

now I set a fakeHash it does show that `sha256-w8D86OrPmxFA4dhShvaFpIbjE49TGoEOSHancwfEklI=`
