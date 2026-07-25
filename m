From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libsoup: libsoup: proxy credentials leak to destination server via proxy-authorization header in connect tunnels
Date: Sat, 25 Jul 2026 16:50:18 +0000
Message-ID: <545678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545678
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2274)

## [CVE-2026-66339](https://nvd.nist.gov/vuln/detail/CVE-2026-66339)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Libsoup: libsoup: proxy credentials leak to destination server via proxy-authorization header in connect tunnels**
A flaw was found in libsoup. After a CONNECT tunnel is established through an HTTP proxy, libsoup incorrectly attaches the Proxy-Authorization header to subsequent HTTPS requests sent through that tunnel to the destination server. This allows the destination server to capture proxy credentials, leading to information disclosure.

### References

- https://access.redhat.com/security/cve/CVE-2026-66339 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2506951](https://bugzilla.redhat.com/show_bug.cgi?id=2506951) (`issue-tracking`, `x_refsource_REDHAT`)

### Affected packages

- `libsoup_3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libsoup_3+in%3Atitle+-%3E+in%3Atitle))
  - 3.6.6@nixos-26.05
  - 3.6.6@nixos-unstable
Affected package maintainers: cc @7c6f434c, @jtojnar, @bobby285271

### Additional comment
```
https://gitlab.gnome.org/GNOME/libsoup/-/work_items/534
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545678
