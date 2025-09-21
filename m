From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.dashy: init
Date: Sun, 21 Sep 2025 04:01:06 +0000
Message-ID: <443896.r3249378421@nixpkgs.nixlore.dev>
In-Reply-To: <443896@nixpkgs.nixlore.dev>
References: <443896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443896#pullrequestreview-3249378421
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good 👍 

Test passed for me locally:
```shell
❯ nix build .#dashy-ui.tests.dashy --print-out-paths 
/nix/store/8q8kk0z2wm2140w7kib8vx9zj98f0sbi-vm-test-run-dashy
```

Reviewed-by: pedorich-n <pedorich-n@users.noreply.github.com>
