From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lisp-modules: Fetch systems over HTTPS
Date: Wed, 23 Jul 2025 19:44:28 +0000
Message-ID: <427484.c3109914955@nixpkgs.nixlore.dev>
In-Reply-To: <427484@nixpkgs.nixlore.dev>
References: <427484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427484#issuecomment-3109914955
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, true - when I was doing the bump, I also had this problem. So I entered the shell from `master` before checking out `staging`, to avoid the rebuild of the shell. So, instead of `nix-shell --command 'sbcl --script ql-import.lisp'`:

```
bash:~/Repos/nixpkgs/pkgs/development/lisp-modules (master) 
$ nix-shell 

[nix-shell:~/Repos//nixpkgs/pkgs/development/lisp-modules]$ git checkout staging
Przełączono na gałąź „staging”
Twoja gałąź jest na bieżąco z „upstream/staging”.

[nix-shell:~/Repos/nixpkgs/pkgs/development/lisp-modules]$ sbcl --script ql-import.lisp
...
```
