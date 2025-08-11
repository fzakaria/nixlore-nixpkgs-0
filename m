From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sing-box: 1.11.15 -> 1.12.3, nixos/sing-box: add user and group, nixosTests.sing-box: migrate config
Date: Mon, 11 Aug 2025 08:01:59 +0000
Message-ID: <430835.c3173666117@nixpkgs.nixlore.dev>
In-Reply-To: <430835@nixpkgs.nixlore.dev>
References: <430835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430835#issuecomment-3173666117
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Prince213 Have you tested `nixosTests.sing-box`? I can't build it successfully because it gets stuck.
```
vm-test-run-sing-box> tproxy: Guest root shell did not produce any data yet...
vm-test-run-sing-box> tproxy:   To debug, enter the VM and run 'systemctl status backdoor.service'.
vm-test-run-sing-box> tproxy: Guest root shell did not produce any data yet...
vm-test-run-sing-box> tproxy:   To debug, enter the VM and run 'systemctl status backdoor.service'.
vm-test-run-sing-box> tproxy: Guest root shell did not produce any data yet...
vm-test-run-sing-box> tproxy:   To debug, enter the VM and run 'systemctl status backdoor.service'.
```
