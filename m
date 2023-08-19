From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: podman fails to connect container to macvlan network after netavark transition
Date: Sat, 19 Aug 2023 22:04:59 +0000
Message-ID: <250263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250263
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

podman fails to connect containers to macvlan networks with network backend set to netavark (which is the new [default](https://github.com/NixOS/nixpkgs/blob/7c75694db9ddc92bbcc60dc3de8c435eb1185c88/nixos/modules/virtualisation/podman/default.nix#L176)).

The error message is 

```
Error: netavark: unable to obtain lease: socket "/run/podman/nv-proxy.sock": No such file or directory (os error 2), is the netavark-dhcp-proxy.socket unit enabled?
```

I can't find the definition for `netavark-dhcp-proxy.socket` anywhere.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250263
