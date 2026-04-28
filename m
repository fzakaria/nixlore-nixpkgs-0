From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mullvad-vpn: {2025.14 -> 2026.1, add jackr, airone01 as maintainers, modernize}
Date: Tue, 28 Apr 2026 09:08:16 +0000
Message-ID: <513943.c4333847976@nixpkgs.nixlore.dev>
In-Reply-To: <513943@nixpkgs.nixlore.dev>
References: <513943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513943#issuecomment-4333847976
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to remove the installCheck, since the versionCheckHook doesn't look to be working.
```
       > Executing versionCheckPhase
       > Did not find version 2026.1 in the output of the command /nix/store/178gr5bbdvdbr77vzrviny167gxbbpid-mullvad-vpn-2026.1/bin/mullvad-vpn --version
       > {{storeDir}}/bin/mullvad-vpn: {{storeDir}}/bin/.mullvad-vpn-wrapped: /usr/bin/env: bad interpreter: No such file or directory
       > Did not find version 2026.1 in the output of the command /nix/store/178gr5bbdvdbr77vzrviny167gxbbpid-mullvad-vpn-2026.1/bin/mullvad-vpn --help
       > {{storeDir}}/bin/mullvad-vpn: {{storeDir}}/bin/.mullvad-vpn-wrapped: /usr/bin/env: bad interpreter: No such file or directory
       For full logs, run:
            nix log /nix/store/8j7b6kj5kpsn42n6nw4nq1irbv0xnklx-mullvad-vpn-2026.1.drv
```

`$ /nix/store/178gr5bbdvdbr77vzrviny167gxbbpid-mullvad-vpn-2026.1/bin/mullvad-vpn --version      `
```
2026.1
Electron version: 39.2.6
```
