From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xmind Attachment Insufficient UI Warning Remote Code Execution Vulnerability
Date: Thu, 26 Feb 2026 14:08:21 +0000
Message-ID: <494380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494380
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-0777](https://nvd.nist.gov/vuln/detail/CVE-2026-0777)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0335)
- affected package maintainers: cc @michalrus

## Description

Xmind Attachment Insufficient UI Warning Remote Code Execution Vulnerability. This vulnerability allows remote attackers to execute arbitrary code on affected installations of Xmind. User interaction is required to exploit this vulnerability in that the target must visit a malicious page or open a malicious file.

The specific flaw exists within the handling of attachments. When opening an attachment, the user interface fails to warn the user of unsafe actions. An attacker can leverage this vulnerability to execute code in the context of current user. Was ZDI-CAN-26034.

Affected packages
- `xmind` (25.07.03033-202507241842@nixos-25.11, 26.01.03145-202510170359@nixos-unstable)

## Additional comment
```
ZDI advisory: https://www.zerodayinitiative.com/advisories/ZDI-26-069/

Apparently mitigated in 26.02
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494380
