From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facter: Add missing gems
Date: Sun, 15 Mar 2026 19:35:43 +0000
Message-ID: <498873.r3950577229@nixpkgs.nixlore.dev>
In-Reply-To: <498873@nixpkgs.nixlore.dev>
References: <498873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498873#pullrequestreview-3950577229
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```shell
$ nix-build -A facter
/nix/store/r5z73lp3hpl6x9qdy1mbj4z94rnica8j-facter-4.10.0
$ ./result/bin/facter |& grep warning
$
```

Thank you!

Reviewed-by: anthonyroussel <anthonyroussel@users.noreply.github.com>
