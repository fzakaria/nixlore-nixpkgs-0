From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Wed, 21 Oct 2026 15:15:06 +0000
Message-ID: <575192.c6319482053@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6319482053
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another affected module is `amdgpu-i2c` (from nixpkgs `linuxKernel.packages.linux_ver.amdgpu-i2c`).

```text
       Last 5 log lines:                                                                                                                                                                      
       > structuredAttrs is enabled                                                                                                                                                           
       > created 22 symlinks in user environment                                                                                                                                              
       > structuredAttrs is enabled                                                                                                                                                           
       > kernel version is 6.18.57                                                                                                                                                            
       > cat: updates/amdgpu-i2c.ko.cer: No such file or directory   
```
