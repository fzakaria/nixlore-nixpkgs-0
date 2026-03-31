From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: crewai: CVE-2026-2286
Date: Tue, 31 Mar 2026 11:52:51 +0000
Message-ID: <505308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505308
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-2286](https://nvd.nist.gov/vuln/detail/CVE-2026-2286)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0867)
- affected package maintainers: cc @liberodark

## Description

CrewAI contains a server-side request forgery vulnerability that enables content acquisition from internal and cloud services, facilitated by the RAG search tools not properly validating URLs provided at runtime.

Affected packages
- `crewai` (0.203.1@nixos-25.11, 1.11.0@nixos-unstable)

## Additional comment
```
https://www.kb.cert.org/vuls/id/221883
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505308
