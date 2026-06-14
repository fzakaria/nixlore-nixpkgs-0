From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] forgejo-runner: 12.10.2 -> 12.11.1
Date: Sun, 14 Jun 2026 18:07:58 +0000
Message-ID: <531443.r4493345044@nixpkgs.nixlore.dev>
In-Reply-To: <531443@nixpkgs.nixlore.dev>
References: <531443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531443#pullrequestreview-4493345044
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ git log --oneline -1
c96984c185df (HEAD) Merge 1c9c2e9a5a339583c5e81482026437444eca193d into 7380c6a1fdda8029f2a8f9465b2609ea17fee336

$ nix-build -A forgejo-runner.tests --system x86_64-linux
/nix/store/pjhxwzpby609nmimsk15bxkv7q1vsmap-vm-test-run-forgejo-sqlite3
/nix/store/pjhxwzpby609nmimsk15bxkv7q1vsmap-vm-test-run-forgejo-sqlite3

$ nix-build -A forgejo-runner --system aarch64-darwin
/nix/store/9wb9mf7ck3zmb79zsg8rqwayi7nr22w4-forgejo-runner-12.11.1
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
