From: "Stroopwafe1" <Stroopwafe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] linuxPackages: add kernelModuleInstallHook, apply hook to appropriate packages
Date: Sat, 24 Oct 2026 11:39:01 +0000
Message-ID: <578004.c6383748139@nixpkgs.nixlore.dev>
In-Reply-To: <578004@nixpkgs.nixlore.dev>
References: <578004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004#issuecomment-6383748139
X-GitHub-Login: Stroopwafe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth: This fixed my build issues for vmware. Where I originally had the error:
```
Cannot build '/nix/store/jf5aq6kjcrr000x13kfmhiyaj5gn70zw-linux-6.18.57-modules.drv'.
       Reason: builder failed with exit code 123.
       Output paths:
         /nix/store/cc5w5ac9ji3x7bwq6lj2akqsc8psgq67-linux-6.18.57-modules
       Last 5 log lines:
       > structuredAttrs is enabled
       > created 159 symlinks in user environment
       > structuredAttrs is enabled
       > kernel version is 6.18.57
       > cat: misc/vmnet.ko.cer: No such file or directory
       For full logs, run:
         nix log /nix/store/jf5aq6kjcrr000x13kfmhiyaj5gn70zw-linux-6.18.57-modules.drv
```
Now I don't anymore and could update my system
