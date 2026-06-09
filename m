From: "ohemelaar-dinum" <ohemelaar-dinum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Graphical glitches after migrating from 25.11 to 26.05
Date: Tue, 09 Jun 2026 07:13:57 +0000
Message-ID: <529794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529794
X-GitHub-Login: ohemelaar-dinum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see these glitches since I updated.

https://github.com/user-attachments/assets/f23cf47b-07a1-4d47-9ace-b07d76716875

I tried reverting back to the major kernel version used by 25.11 but it didn't help. The version in my last 25.11 config was `6.12.84`, under 26.05 I installed `6.12.92` like so:
```nix
  boot.kernelPackages = pkgs.linuxPackages_6_12;
```
What else can I test to find what causes this issue ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/529794
