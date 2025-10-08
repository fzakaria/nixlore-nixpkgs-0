From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: virtualisation.libvirtd.enable=true shellcheck error
Date: Wed, 08 Oct 2025 16:46:13 +0000
Message-ID: <449989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449989
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On current unstable 

```shell
error: builder for '/nix/store/yc16sjkgf4vn3wzcb6g9hb00349dhjl3-unit-script-libvirtd-config-start.drv' failed with exit code 1;
       last 7 log lines:
       >
       > In /nix/store/pc94i4p47db1qwixqrxprwkiz63xily6-unit-script-libvirtd-config-start/bin/libvirtd-config-start line 34:
       > cp -sfv $(
       >         ^-- SC2046 (warning): Quote this to prevent word splitting.
       >
       > For more information:
       >   https://www.shellcheck.net/wiki/SC2046 -- Quote this to prevent word splitt...
       For full logs, run:
        nix log /nix/store/yc16sjkgf4vn3wzcb6g9hb00349dhjl3-unit-script-libvirtd-config-start.drv
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/449989
