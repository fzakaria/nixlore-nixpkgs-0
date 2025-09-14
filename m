From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Sun, 14 Sep 2025 19:14:08 +0000
Message-ID: <437667.c3289801626@nixpkgs.nixlore.dev>
In-Reply-To: <437667@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#issuecomment-3289801626
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ofborg test anubis

Failed with the following log, while `nix-build -A nixosTests.anubis` succeeds locally.  
Not sure why, any idea?

```
       > !!!     machineLegacy.wait_for_open_unix_socket("/run/anubis/anubis.sock")
       > !!! 
       > !!! RequestedAssertionFailed: action timed out after 900 tries with one-second pause in-between
       > cleanup
       > kill machine (pid 11)
       > qemu-system-aarch64: terminating on signal 15 from pid 8 (/nix/store/a65r9k46dxhyx2gn60bpx7j62anjdjr7-python3-3.13.7/bin/python3.13)
       > kill vlan (pid 9)
       > (finished: cleanup, in 0.00 seconds)
       For full logs, run:
         nix log /nix/store/ka0qq6n6qpqs55ly6377wpgfp3hfqw52-vm-test-run-anubis.drv
```
