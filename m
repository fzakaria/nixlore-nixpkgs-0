From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Domoticz < 2026.1 Stored XSS via Hardware Configuration Endpoint
Date: Thu, 26 Mar 2026 08:09:53 +0000
Message-ID: <503641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503641
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-1001](https://nvd.nist.gov/vuln/detail/CVE-2026-1001)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0748)
- affected package maintainers: cc @nuxeh

## Description

Domoticz versions prior to 2026.1 contain a stored cross-site scripting vulnerability in the Add Hardware and rename device functionality of the web interface that allows authenticated administrators to execute arbitrary scripts by supplying crafted names containing script or HTML markup. Attackers can inject malicious code that is stored and rendered without proper output encoding, causing script execution in the browsers of users viewing the affected page and enabling unauthorized actions within their session context.

Affected packages
- `domoticz` (2024.7@nixos-25.11, 2024.7@nixos-unstable)

## Additional comment
```
3rd party "advisory": https://www.vulncheck.com/advisories/domoticz-stored-xss-via-hardware-configuration-endpoint
Apparently mentioned in upstream release notes https://www.domoticz.com/2026.1/ as "Better XSS prevention"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/503641
