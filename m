From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion about auto-updating packages
Date: Sat, 06 Dec 2025 19:45:37 +0000
Message-ID: <467806.c3621053349@nixpkgs.nixlore.dev>
In-Reply-To: <467806@nixpkgs.nixlore.dev>
References: <467806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467806#issuecomment-3621053349
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
>   passthru.updateScript = nix-update-script { };  # If this would be helpful everywhere, why is it not a default?
> ```

In fact, it is the default for Python packages:
https://github.com/NixOS/nixpkgs/blob/bd04172bf700da1a466a1bd99d968df1a69cda6a/pkgs/development/interpreters/python/mk-python-derivation.nix#L422
