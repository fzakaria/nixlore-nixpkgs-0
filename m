From: "CouldBeMathijs" <CouldBeMathijs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Wed, 28 Oct 2026 16:52:42 +0000
Message-ID: <575192.c6475171598@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6475171598
X-GitHub-Login: CouldBeMathijs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cawilliamson @deinferno @vifino 

As this issue also applies to vmware, and there's currently no vmware-specific issue, it felt right to also tag you.
```
       > structuredAttrs is enabled
       > created 16 symlinks in user environment
       > structuredAttrs is enabled
       > kernel version is 7.3.0
       > cat: misc/vmmon.ko.cer: No such file or directory
       > cat: misc/vmnet.ko.cer: No such file or directory
```
This issue exists on both linuxKernel and linuxKernel_latest
