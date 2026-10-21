From: "Kladki" <Kladki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/syncthing: option to set device's addresses
Date: Wed, 21 Oct 2026 14:11:44 +0000
Message-ID: <576857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576857
X-GitHub-Login: Kladki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, you cannot set the connection addresses for devices within nixos, and setting them through the GUI doesn't persist if the device ID is set in the config. 
This used to specify the ip/host + port combinations that should be used to connect to the remote device, and is useful if your devices aren't able to naturally discover each other with the `dynamic` default, or if you just want to force the connection over a specific network (such as via a VPN).

[Documentation](https://docs.syncthing.net/users/config.html#config-option-device.address)

## Notify maintainers
@doronbehar @Seudonym

(Sorry if I'm not supposed to notify, I wasn't sure since there isn't a template for this)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576857
