From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incomplete privilege drop for com.system76.CosmicGreeter.GetUserData
Date: Tue, 31 Mar 2026 11:54:00 +0000
Message-ID: <505332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505332
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-25704](https://nvd.nist.gov/vuln/detail/CVE-2026-25704)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0891)
- affected package maintainers: cc @ahoneybun, @a-kenji, @thefossguy, @HeitorAugustoLN, @michaelBelsanti, @alyssais, @drakon64, @nyabinary, @Pandapip1

## Description

A Privilege Dropping / Lowering Errors/Time-of-check Time-of-use (TOCTOU) Race Condition vulnerability in  cosmic-greeter can allow an attacker to regain privileges that should have been dropped and abuse them in the racy checking logic.

This issue affects cosmic-greeter before https://github.Com/pop-os/cosmic-greeter/pull/426.

Affected packages
- `cosmic-greeter` (1.0.0@nixos-25.11, 1.0.8@nixos-unstable)

## Additional comment
```
https://bugzilla.suse.com/show_bug.cgi?id=CVE-2026-25704
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505332
