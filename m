From: "elbaro" <elbaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia open module automatically opts into kernel parameter nvidia.NVreg_OpenRmEnableUnsupportedGpus=1
Date: Sun, 22 Feb 2026 02:04:43 +0000
Message-ID: <438930.c3939920667@nixpkgs.nixlore.dev>
In-Reply-To: <438930@nixpkgs.nixlore.dev>
References: <438930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438930#issuecomment-3939920667
X-GitHub-Login: elbaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```c
/*
 * Option: OpenRmEnableUnsupportedGpus
 *
 * This option to require opt in for use of Open RM on non-Data Center
 * GPUs is deprecated and no longer required. The kernel module parameter
 * is left here, though ignored, for backwards compatibility.
 */
#define __NV_OPENRM_ENABLE_UNSUPPORTED_GPUS OpenRmEnableUnsupportedGpus
```

https://github.com/NVIDIA/open-gpu-kernel-modules/blob/550.78/kernel-open/nvidia/nv-reg.h#L771-L778

The deprecation comment is added in 2023. Is the parameter still in effect?
