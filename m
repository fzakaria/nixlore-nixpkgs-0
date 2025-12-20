From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suricata: 7.0.10 -> 8.0.2
Date: Sat, 20 Dec 2025 10:56:32 +0000
Message-ID: <472650.c3677727339@nixpkgs.nixlore.dev>
In-Reply-To: <472650@nixpkgs.nixlore.dev>
References: <472650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472650#issuecomment-3677727339
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also have make test : `nixosTests.suricata`

```
ids: (finished: waiting for unit suricata.service, in 5.79 seconds)
ids: must succeed: suricatasc -c 'iface-list' | /nix/store/qvbwz06cqra3cmlra40v0adw75j6j7wm-jq-1.8.1-bin/bin/jq .message.count
ids: (finished: must succeed: suricatasc -c 'iface-list' | /nix/store/qvbwz06cqra3cmlra40v0adw75j6j7wm-jq-1.8.1-bin/bin/jq .message.count, in 0.02 seconds)
(finished: subtest: suricata configuration test, in 5.81 seconds)
subtest: suricata rule test
helper: waiting for unit nginx.service
helper: waiting for the VM to finish booting
helper: Guest shell says: b'Spawning backdoor root shell...\n'
helper: connected to guest root shell
helper: (connecting took 0.00 seconds)
helper: (finished: waiting for the VM to finish booting, in 0.00 seconds)
helper: (finished: waiting for unit nginx.service, in 0.02 seconds)
ids: waiting for unit suricata.service
ids: (finished: waiting for unit suricata.service, in 0.02 seconds)
ids: must succeed: curl http://192.168.1.1/id/
ids #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
ids #                                  Dload  Upload   Total   Spent    Left  Speed
ids #   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0100    38 100    38   0     0  2092     0  --:--:-- --:--:-- --:--:--  2235
ids: (finished: must succeed: curl http://192.168.1.1/id/, in 0.05 seconds)
ids: must succeed: tail -n 1 /var/log/suricata/fast.log
ids: (finished: must succeed: tail -n 1 /var/log/suricata/fast.log, in 0.01 seconds)
(finished: subtest: suricata rule test, in 0.10 seconds)
(finished: run the VM test script, in 6.01 seconds)
test script finished in 6.05s
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13)
ids # [    5.491259] dhcpcd[754]: eth0: carrier acquired
vde_switch: EOF data port: Interrupted system call
kill machine (pid 31)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.01 seconds)
/nix/store/pxhji1gkb80n09cxcppnngs3diba2fc9-vm-test-run-suricata
```
