From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: niri: doesn't start after updating to `26.11.20261001`
Date: Mon, 19 Oct 2026 08:18:18 +0000
Message-ID: <575803.c6262828726@nixpkgs.nixlore.dev>
In-Reply-To: <575803@nixpkgs.nixlore.dev>
References: <575803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575803#issuecomment-6262828726
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Oct 19 01:44:14 polaris niri[13472]: 2026-10-18T23:44:14.210086Z  WARN niri::backend::tty: error adding primary node device, display-only devices may not work: No such file or directory (os error 2)
Oct 19 01:44:14 polaris niri[13472]: 2026-10-18T23:44:14.210103Z DEBUG niri::backend::tty: adding device: 57856 "/dev/dri/card0"
Oct 19 01:44:14 polaris niri[13472]: 2026-10-18T23:44:14.238649Z DEBUG niri::backend::tty: failed to initialize renderer, falling back to primary gpu: None of the following EGL extensions is supported by the underlying EGL implementation, at least one is required: ["EGL_EXT_device_query"]
Oct 19 01:44:14 polaris niri[13472]: 2026-10-18T23:44:14.238794Z  WARN niri::backend::tty: error adding device: no allocator available for device
```
this very much smells like a gpu driver issue and i can't replicate it. could you try downgrading your gpu driver?
