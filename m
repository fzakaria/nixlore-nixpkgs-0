From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers.writeNginxConfig: fix cross compilation
Date: Fri, 19 Jun 2026 20:00:01 +0000
Message-ID: <529278.c4754365920@nixpkgs.nixlore.dev>
In-Reply-To: <529278@nixpkgs.nixlore.dev>
References: <529278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529278#issuecomment-4754365920
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tests & build pass
```
$ nix-build -A nginx.tests
/nix/store/fpx1b6fq3jhqbwyzqskbfkmhpwdyq9yl-vm-test-run-nginx
/nix/store/8j6x7vbj2qkcgwvqcs83bzvhpwxfby8s-vm-test-run-nginx
/nix/store/abfin1bffz8wfm0llk515s860hw5qqc1-vm-test-run-nginx
/nix/store/zv3109gi13f2a0fmr8gk4yz9lch3vb4k-vm-test-run-nginx-auth
/nix/store/6xmjvz8g6gwg49p295b3jjz1xa6qz3k1-vm-test-run-nginx-etag
/nix/store/l5glg75wmrlqcmpbqrhmjyqawnn9c65p-vm-test-run-nginx-etag-compression
/nix/store/3857arj5cp5v4kypfdljcfwldinndx73-vm-test-run-nginx-globalredirect
/nix/store/zy57c9a9ian744f12w9d8yaks7qjh9ll-vm-test-run-nginx-proxyprotocol
/nix/store/32pcb8i5q8nyx09zzan8p521zqsyn9kz-vm-test-run-nginx-pubhtml
/nix/store/c723a8xppwrac30d3lvng2808079b9sm-vm-test-run-nginx-sso
/nix/store/5chw3gj1m5p3k1xg039n9wjirf24rlvb-vm-test-run-nginx-status-page
/nix/store/f2ijg0awfmbr9g2ncv263wxxz39pphhr-vm-test-run-nginx-unix-socket
/nix/store/ljvwpmifip9y2p5m3cnjhxwb5d3dqh0m-vm-test-run-nginx-variant-angie
/nix/store/zq4f94q7glwkya6mfglqqyxh86ag9inb-vm-test-run-nginx-variant-nginxMainline
/nix/store/4vw8haz2wh6b6xj72dp65v7cmgwjxykl-vm-test-run-nginx-variant-nginxShibboleth
/nix/store/phhd0avmj346fp7vd3kxi0kajk1zgw0q-vm-test-run-nginx-variant-nginxStable
/nix/store/bk0fvhcngvg8gqi9cqz4bv9ic94rqi2q-vm-test-run-nginx-variant-openresty
/nix/store/5mlliipdgv7z9r6l230cjlrqq28h7j3d-vm-test-run-nginx-variant-tengine
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 529278`
Commit: `d72cff76c8d64e983c13f2b61851eb5509e99ab1`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tests.testers.lycheeLinkCheck.network
