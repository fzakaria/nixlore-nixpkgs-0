From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: cleanup common-config after 5.4 drop
Date: Fri, 31 Oct 2025 15:14:19 +0000
Message-ID: <456924.c3473535642@nixpkgs.nixlore.dev>
In-Reply-To: <456924@nixpkgs.nixlore.dev>
References: <456924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456924#issuecomment-3473535642
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
< # Linux/x86_64 5.10.245 Kernel Configuration
---
> # Linux/x86_64 5.10.246 Kernel Configuration
6568c6568
< # CONFIG_DRM_VBOXVIDEO is not set
---
> CONFIG_DRM_VBOXVIDEO=m
8346c8346
< # CONFIG_VBOXGUEST is not set
---
> CONFIG_VBOXGUEST=m
10003a10004
> CONFIG_VBOXSF_FS=m
```
