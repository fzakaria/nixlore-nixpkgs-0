From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.torch: enable gfx1010 and gfx1012 targets
Date: Thu, 25 Jun 2026 02:42:43 +0000
Message-ID: <535026.c4795358898@nixpkgs.nixlore.dev>
In-Reply-To: <535026@nixpkgs.nixlore.dev>
References: <535026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535026#issuecomment-4795358898
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still broken in the same way :/

```
nix log /nix/store/9jvk82dz4v6awkca7cv52n7cw395k3gq-python3.13-torch-2.12.0.drv | grep error:
/nix/store/2sqagwrz1fws526x3k6zvp7wjry37gi4-rocm-merged/include/ck/utility/amd_buffer_addressing_builtins.hpp:32:48: error: use of undeclared identifier 'CK_BUFFER_RESOURCE_3RD_DWORD'
/nix/store/2sqagwrz1fws526x3k6zvp7wjry37gi4-rocm-merged/include/ck/utility/amd_buffer_addressing_builtins.hpp:47:48: error: use of undeclared identifier 'CK_BUFFER_RESOURCE_3RD_DWORD'
/nix/store/2sqagwrz1fws526x3k6zvp7wjry37gi4-rocm-merged/include/ck/utility/amd_buffer_addressing_builtins.hpp:60:22: error: use of undeclared identifier 'CK_BUFFER_RESOURCE_3RD_DWORD'
/nix/store/2sqagwrz1fws526x3k6zvp7wjry37gi4-rocm-merged/include/ck/utility/amd_buffer_addressing_builtins.hpp:72:22: error: use of undeclared identifier 'CK_BUFFER_RESOURCE_3RD_DWORD'
```
