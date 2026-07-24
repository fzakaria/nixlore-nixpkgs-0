From: "robsliwi" <robsliwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ansible-core: argument injection in ansible-galaxy collection install via git clone (incomplete fix for cve-2026-11332)
Date: Fri, 24 Jul 2026 16:55:15 +0000
Message-ID: <544978.c5072305362@nixpkgs.nixlore.dev>
In-Reply-To: <544978@nixpkgs.nixlore.dev>
References: <544978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544978#issuecomment-5072305362
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`2.21.1` is not affected as it contains https://github.com/ansible/ansible/commit/edee59aa15abcc74d920bb3e9c3835ab8db05a2f.
There we need to backport this to `26.05`.

On the other hand we got https://github.com/NixOS/nixpkgs/pull/541789 in the pipeline that bumps it to `2.21.2`.
Will create the backports and link them here.
