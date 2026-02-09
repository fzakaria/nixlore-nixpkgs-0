From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: resolved
Date: Mon, 09 Feb 2026 08:56:38 +0000
Message-ID: <488657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488657
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delliottxyz,

I noticed than `services.resolved.extraConfig` is removed.
I used this option as follows:

```nix
  services.resolved.llmnr = "false";
  services.resolved.extraConfig = ''
    DNSStubListener=true
    DNSStubListenerExtra=192.168.11.1
  '';
```

Suggested new alternative (`services.resolved.settings`) does not have correspondent option or an escape hatch.

```
ab385083dca84 (Darragh Elliott    2025-06-14  73)     (mkRemovedOptionModule [
ab385083dca84 (Darragh Elliott    2025-06-14  74)       "services"
ab385083dca84 (Darragh Elliott    2025-06-14  75)       "resolved"
ab385083dca84 (Darragh Elliott    2025-06-14  76)       "extraConfig"
ab385083dca84 (Darragh Elliott    2025-06-14  77)     ] "Use services.resolved.settings instead")
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/488657
