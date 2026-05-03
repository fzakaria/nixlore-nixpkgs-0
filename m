From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.35.8 -> 1.36.0
Date: Sun, 03 May 2026 14:56:44 +0000
Message-ID: <516109.c4366450891@nixpkgs.nixlore.dev>
In-Reply-To: <516109@nixpkgs.nixlore.dev>
References: <516109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516109#issuecomment-4366450891
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS tests pass on x86_64-linux:

```
/nix/store/mjblpsbqsxhzgdixxxbb11ymxdx18mqy-vm-test-run-sqlite
/nix/store/w4glm61qpab1pwpbqifj2lab93hshpmi-vm-test-run-sqlite-backup
/nix/store/vxk1r4ac7yxzq4zsjymlzn5x8gw9xn37-vm-test-run-postgresql
/nix/store/r6zw41q8mw3ygx5awdnahnlhz3k92dk9-vm-test-run-mysql
```

aarch64-linux fails with `selenium.common.exceptions.NoSuchDriverException: Unable to obtain driver for firefox` before vaultwarden is exercised - pre-existing selenium/geckodriver discovery issue on aarch64, unrelated to this PR.
