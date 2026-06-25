From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: warp-terminal: security issues < 0.2026.05.13.09.15.stable_01
Date: Thu, 25 Jun 2026 09:17:55 +0000
Message-ID: <535203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535203
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1981)

## [CVE-2026-48719](https://nvd.nist.gov/vuln/detail/CVE-2026-48719)

**8.0 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Warp branch selector command injection via Git branch names**
Warp is an agentic development environment. From 0.2025.08.06.08.12.stable_00 until 0.2026.05.06.15.42.stable_01, Warp contains a command injection in the prompt branch selector. A user who can publish a branch to a Git repository opened in Warp can cause a crafted branch name to be interpreted by the victim's shell if the victim selects that branch from the UI. This vulnerability is fixed in 0.2026.05.06.15.42.stable_01.

### References

- [https://github.com/warpdotdev/warp/security/advisories/GHSA-hgvx-4xvm-39pw](https://github.com/warpdotdev/warp/security/advisories/GHSA-hgvx-4xvm-39pw) (`x_refsource_CONFIRM`)
- [https://github.com/warpdotdev/warp/commit/4295ec08d01912fe355351547e541277f29288cd](https://github.com/warpdotdev/warp/commit/4295ec08d01912fe355351547e541277f29288cd) (`x_refsource_MISC`)

### Affected packages

- `warp-terminal` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+warp-terminal+in%3Atitle+-%3E+in%3Atitle))
  - 0.2026.04.15.08.45.stable_04@nixos-26.05
  - 0.2026.06.03.09.49.stable_01@nixos-unstable
Affected package maintainers: cc @i-am-logger, @FlameFlag, @JohnRTitor

### Additional comment
```
Needs a backport to 26.05
```
## [CVE-2026-48732](https://nvd.nist.gov/vuln/detail/CVE-2026-48732)

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Warp: Remote SSH cwd can lead to unauthorized remote command execution**
Warp is an agentic development environment. From 0.2023.03.21.08.02.stable_00 until 0.2026.05.06.15.42.stable_01, Warp contains a command injection issue in the legacy SSH background command path. Warp used the remote working directory reported by the session when building helper commands for SSH-backed metadata collection. A remote host, repository, or directory name controlled by an attacker could cause that helper command to execute additional shell syntax on the remote host as the victim's authenticated SSH account. This vulnerability is fixed in 0.2026.05.06.15.42.stable_01.

### References

- [https://github.com/warpdotdev/warp/security/advisories/GHSA-qqpc-wvvw-4269](https://github.com/warpdotdev/warp/security/advisories/GHSA-qqpc-wvvw-4269) (`x_refsource_CONFIRM`)
- [https://github.com/warpdotdev/warp/commit/88c344e2de662a935f0ef0896458494ef2413add](https://github.com/warpdotdev/warp/commit/88c344e2de662a935f0ef0896458494ef2413add) (`x_refsource_MISC`)

### Affected packages

- `warp-terminal` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+warp-terminal+in%3Atitle+-%3E+in%3Atitle))
  - 0.2026.04.15.08.45.stable_04@nixos-26.05
  - 0.2026.06.03.09.49.stable_01@nixos-unstable
Affected package maintainers: cc @i-am-logger, @FlameFlag, @JohnRTitor

### Additional comment
```
Needs a backport to 26.05
```
## [CVE-2026-48731](https://nvd.nist.gov/vuln/detail/CVE-2026-48731)

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Warp: Linux external editor command injection**
Warp is an agentic development environment. From 0.2024.02.20.08.01.stable_01 until 0.2026.05.06.15.42.stable_01, Warp contains a command injection issue in the Linux external editor launcher. Warp expanded freedesktop .desktop Exec templates for affected editor integrations and executed the expanded command through a shell. A user who opens an attacker-controlled local file path through an affected external editor or system-default editor route can cause shell syntax embedded in that path to execute as the local user. This vulnerability is fixed in 0.2026.05.06.15.42.stable_01.

### References

- [https://github.com/warpdotdev/warp/security/advisories/GHSA-7xgc-mhc8-g7wc](https://github.com/warpdotdev/warp/security/advisories/GHSA-7xgc-mhc8-g7wc) (`x_refsource_CONFIRM`)
- [https://github.com/warpdotdev/warp/commit/861dacea2683f2fe263c3c3a1381c3cbb2b66809](https://github.com/warpdotdev/warp/commit/861dacea2683f2fe263c3c3a1381c3cbb2b66809) (`x_refsource_MISC`)

### Affected packages

- `warp-terminal` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+warp-terminal+in%3Atitle+-%3E+in%3Atitle))
  - 0.2026.04.15.08.45.stable_04@nixos-26.05
  - 0.2026.06.03.09.49.stable_01@nixos-unstable
Affected package maintainers: cc @i-am-logger, @FlameFlag, @JohnRTitor

### Additional comment
```
Needs a backport to 26.05
```
## [CVE-2026-54686](https://nvd.nist.gov/vuln/detail/CVE-2026-54686)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Warp: DCS lifecycle hook spoofing can alter terminal session metadata**
Warp is an agentic development environment. From 0.2021.04.25.23.05.stable_00 until 0.2026.05.06.15.42.stable_01, Warp accepted certain state-mutating terminal lifecycle hooks from the PTY stream without verifying that the hooks were emitted by Warp's shell integration for the active session. An attacker who could cause a victim to view attacker-controlled terminal output in Warp could spoof selected lifecycle metadata, including the current working directory reported for the active block or SSH session transport metadata. This vulnerability is fixed in 0.2026.05.06.15.42.stable_01.

### References

- [https://github.com/warpdotdev/warp/security/advisories/GHSA-9w2v-jhww-vm85](https://github.com/warpdotdev/warp/security/advisories/GHSA-9w2v-jhww-vm85) (`x_refsource_CONFIRM`)
- [https://github.com/warpdotdev/warp/commit/32d21d15c9a3da1a923d1ed66226cf5cba081d16](https://github.com/warpdotdev/warp/commit/32d21d15c9a3da1a923d1ed66226cf5cba081d16) (`x_refsource_MISC`)
- [https://github.com/warpdotdev/warp/commit/51bd3267803c5cc0a45074fa19fd50162be7c917](https://github.com/warpdotdev/warp/commit/51bd3267803c5cc0a45074fa19fd50162be7c917) (`x_refsource_MISC`)

### Affected packages

- `warp-terminal` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+warp-terminal+in%3Atitle+-%3E+in%3Atitle))
  - 0.2026.04.15.08.45.stable_04@nixos-26.05
  - 0.2026.06.03.09.49.stable_01@nixos-unstable
Affected package maintainers: cc @i-am-logger, @FlameFlag, @JohnRTitor

### Additional comment
```
Needs a backport to 26.05
```
## [CVE-2026-54699](https://nvd.nist.gov/vuln/detail/CVE-2026-54699)

**7.7 HIGH** | CVSS:3.1/AV:L/AC:H/PR:N/UI:R/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Warp: OS command injection when opening terminal links from WSL**
Warp is an agentic development environment. From 0.2024.03.12.08.02.stable_01 until 0.2026.05.06.15.42.stable_01, Warp contains an OS command injection vulnerability in the WSL URL-opening fallback. When Warp is running under WSL and cannot open a URL through wslview, it falls back to a Windows command processor path. A URL controlled through terminal output can reach that fallback when the user opens the link. This vulnerability is fixed in 0.2026.05.06.15.42.stable_01.

### References

- [https://github.com/warpdotdev/warp/security/advisories/GHSA-xmw3-wj6r-48m4](https://github.com/warpdotdev/warp/security/advisories/GHSA-xmw3-wj6r-48m4) (`x_refsource_CONFIRM`)
- [https://github.com/warpdotdev/warp/commit/c66cff48afba73bb1f26f82e5d524018bacb748e](https://github.com/warpdotdev/warp/commit/c66cff48afba73bb1f26f82e5d524018bacb748e) (`x_refsource_MISC`)

### Affected packages

- `warp-terminal` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+warp-terminal+in%3Atitle+-%3E+in%3Atitle))
  - 0.2026.04.15.08.45.stable_04@nixos-26.05
  - 0.2026.06.03.09.49.stable_01@nixos-unstable
Affected package maintainers: cc @i-am-logger, @FlameFlag, @JohnRTitor

### Additional comment
```
Needs a backport to 26.05
```
## [CVE-2026-48725](https://nvd.nist.gov/vuln/detail/CVE-2026-48725)

**8.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Warp may allow terminal output to access the local clipboard through OSC 52**
Warp is an agentic development environment. From 0.2021.04.25.23.05.stable_00 until 0.2026.05.06.15.42.stable_01, Warp allows terminal output to request access to the local system clipboard. A malicious remote host, remote program, or other attacker-controlled terminal output source can trigger clipboard reads or writes without a separate confirmation step. This crosses the trust boundary between untrusted terminal output and the user's local desktop clipboard. This vulnerability is fixed in 0.2026.05.06.15.42.stable_01.

### References

- [https://github.com/warpdotdev/warp/security/advisories/GHSA-wgqj-4c26-7c4g](https://github.com/warpdotdev/warp/security/advisories/GHSA-wgqj-4c26-7c4g) (`x_refsource_CONFIRM`)
- [https://github.com/warpdotdev/warp/commit/b1a41d0b1aba9f40db1e5ceb695183452a894003](https://github.com/warpdotdev/warp/commit/b1a41d0b1aba9f40db1e5ceb695183452a894003) (`x_refsource_MISC`)

### Affected packages

- `warp-terminal` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+warp-terminal+in%3Atitle+-%3E+in%3Atitle))
  - 0.2026.04.15.08.45.stable_04@nixos-26.05
  - 0.2026.06.03.09.49.stable_01@nixos-unstable
Affected package maintainers: cc @i-am-logger, @FlameFlag, @JohnRTitor

### Additional comment
```
Needs a backport to 26.05
```
## [CVE-2026-48704](https://nvd.nist.gov/vuln/detail/CVE-2026-48704)

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Warp Markdown notebook links may open executable local files**
Warp is an agentic development environment. From 0.2023.10.24.08.03.stable_00 until 0.2026.05.06.15.42.stable_01, Warp may open executable local files through the operating system default file handler. A malicious Markdown document or project can contain a local-file link that appears as normal rendered content. If a user opens the Markdown in Warp and clicks the link, affected builds may route the resolved local file to a platform file opener instead of limiting the action to safe viewer/editor targets. This vulnerability is fixed in 0.2026.05.06.15.42.stable_01.

### References

- [https://github.com/warpdotdev/warp/security/advisories/GHSA-589x-4mxh-jcrf](https://github.com/warpdotdev/warp/security/advisories/GHSA-589x-4mxh-jcrf) (`x_refsource_CONFIRM`)
- [https://github.com/warpdotdev/warp/commit/7f0c4dd2322198f1b39890f8e6bcdc606c6a3c74](https://github.com/warpdotdev/warp/commit/7f0c4dd2322198f1b39890f8e6bcdc606c6a3c74) (`x_refsource_MISC`)

### Affected packages

- `warp-terminal` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+warp-terminal+in%3Atitle+-%3E+in%3Atitle))
  - 0.2026.04.15.08.45.stable_04@nixos-26.05
  - 0.2026.06.03.09.49.stable_01@nixos-unstable
Affected package maintainers: cc @i-am-logger, @FlameFlag, @JohnRTitor

### Additional comment
```
Needs a backport to 26.05
```
## [CVE-2026-48703](https://nvd.nist.gov/vuln/detail/CVE-2026-48703)

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Warp: Command Injection via Warp code search tool arguments**
Warp is an agentic development environment. From 0.2025.04.09.08.11.stable_00 until 0.2026.05.06.15.42.stable_01, Warp contains a command execution policy bypass in Agent code search tools. The affected Grep and FileGlob actions are authorized as read/search operations, but their implementations build shell command strings from Agent-controlled inputs (search text, paths, glob patterns) and execute them in the active terminal session. This vulnerability is fixed in 0.2026.05.06.15.42.stable_01.

### References

- [https://github.com/warpdotdev/warp/security/advisories/GHSA-8r78-7jwh-m6hm](https://github.com/warpdotdev/warp/security/advisories/GHSA-8r78-7jwh-m6hm) (`x_refsource_CONFIRM`)
- [https://github.com/warpdotdev/warp/commit/43f4f483e0c2dd253d2aaa8a495b2d71f0208c40](https://github.com/warpdotdev/warp/commit/43f4f483e0c2dd253d2aaa8a495b2d71f0208c40) (`x_refsource_MISC`)

### Affected packages

- `warp-terminal` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+warp-terminal+in%3Atitle+-%3E+in%3Atitle))
  - 0.2026.04.15.08.45.stable_04@nixos-26.05
  - 0.2026.06.03.09.49.stable_01@nixos-unstable
Affected package maintainers: cc @i-am-logger, @FlameFlag, @JohnRTitor

### Additional comment
```
Needs a backport to 26.05
```
## [CVE-2026-48721](https://nvd.nist.gov/vuln/detail/CVE-2026-48721)

**8.6 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Warp: Env-var prefixes can lead to denylisted command autoexecution**
Warp is an agentic development environment. From 0.2025.10.08.08.12.stable_00 until 0.2026.05.06.15.42.stable_01, Warp contains a command execution permission-check bypass in the default unsandboxed CLI agent profile. The CLI profile is non-interactive and relies on a command denylist as a safety boundary for commands that should require confirmation. Because command strings were checked before canonicalizing leading environment-variable assignments, an attacker who can influence the agent's command output may cause denylisted commands to be treated as non-denylisted. This vulnerability is fixed in 0.2026.05.06.15.42.stable_01.

### References

- [https://github.com/warpdotdev/warp/security/advisories/GHSA-3839-h8jj-ph82](https://github.com/warpdotdev/warp/security/advisories/GHSA-3839-h8jj-ph82) (`x_refsource_CONFIRM`)
- [https://github.com/warpdotdev/warp/commit/0c1e243292c642d9a7748f80813b6fdfc0b31a9e](https://github.com/warpdotdev/warp/commit/0c1e243292c642d9a7748f80813b6fdfc0b31a9e) (`x_refsource_MISC`)

### Affected packages

- `warp-terminal` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+warp-terminal+in%3Atitle+-%3E+in%3Atitle))
  - 0.2026.04.15.08.45.stable_04@nixos-26.05
  - 0.2026.06.03.09.49.stable_01@nixos-unstable
Affected package maintainers: cc @i-am-logger, @FlameFlag, @JohnRTitor

### Additional comment
```
Needs a backport to 26.05
```
## [CVE-2026-48720](https://nvd.nist.gov/vuln/detail/CVE-2026-48720)

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Warp: SSH remote output can lead to local file overwrite and persistence**
Warp is an agentic development environment. From 0.2025.03.05.08.02.stable_00 until 0.2026.05.06.15.42.stable_01, Warp accepts non-inline `OSC 1337;File` payloads from terminal output and materialize the decoded payload as a local file without an additional confirmation step. This vulnerability is fixed in 0.2026.05.06.15.42.stable_01.

### References

- [https://github.com/warpdotdev/warp/security/advisories/GHSA-5h96-jrrq-6hxq](https://github.com/warpdotdev/warp/security/advisories/GHSA-5h96-jrrq-6hxq) (`x_refsource_CONFIRM`)
- [https://github.com/warpdotdev/warp/commit/f3b9ce1c8fd13d037526c447418d809087722daa](https://github.com/warpdotdev/warp/commit/f3b9ce1c8fd13d037526c447418d809087722daa) (`x_refsource_MISC`)

### Affected packages

- `warp-terminal` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+warp-terminal+in%3Atitle+-%3E+in%3Atitle))
  - 0.2026.04.15.08.45.stable_04@nixos-26.05
  - 0.2026.06.03.09.49.stable_01@nixos-unstable
Affected package maintainers: cc @i-am-logger, @FlameFlag, @JohnRTitor

### Additional comment
```
Needs a backport to 26.05
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/535203
