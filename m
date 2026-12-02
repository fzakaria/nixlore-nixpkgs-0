From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rubyPackages.addressable: security issues < 2.10.0
Date: Wed, 02 Dec 2026 14:08:42 +0000
Message-ID: <596616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596616
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3760)

## [CVE-2026-141529](https://tracker.security.nixos.org/suggestions/by-id/82637) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-141529))

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Addressable::Template builds its regexp in quadratic time for patterns with non-ASCII characters**
Addressable is an alternative implementation to the URI implementation that is part of Ruby's standard library. From 2.9.1 until 2.10.0, Addressable::Template builds its cached regular expression in quadratic time when an untrusted template pattern contains non-ASCII text or a long run of adjacent expressions. Operations that compile or inspect such templates, including match, extract, to_regexp, variables, variable_defaults, and freeze, can consume excessive CPU and cause denial of service. This issue is fixed in version 2.10.0.

### References

- [https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0](https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0) (`x_refsource_MISC`)
- [https://github.com/sporkmonger/addressable/security/advisories/GHSA-h78h-gj97-g737](https://github.com/sporkmonger/addressable/security/advisories/GHSA-h78h-gj97-g737) (`x_refsource_CONFIRM`)
- [https://github.com/sporkmonger/addressable/commit/ebe911f8623bcc664d2e6df079c96c325ad181c8](https://github.com/sporkmonger/addressable/commit/ebe911f8623bcc664d2e6df079c96c325ad181c8) (`x_refsource_MISC`)

## [CVE-2026-141530](https://tracker.security.nixos.org/suggestions/by-id/82925) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-141530))

**3.1 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Addressable pure IDNA implementation skips the nameprep bidi rule, so hosts under different domains can display identically**
Addressable is an alternative implementation to the URI implementation that is part of Ruby's standard library. From 2.0.0 until 2.10.0, the pure-Ruby Addressable::IDNA.to_unicode implementation omits the IDNA2003 nameprep bidirectional-label rule. Addressable::URI#display_uri can render an attacker-controlled host identically to a target host only when the target has a right-to-left label with digits beside a dot and the attacker's complementary domain completes that displayed name. A user who trusts the displayed host can therefore be misled about the actual domain. This issue is fixed in version 2.10.0.

### References

- [https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0](https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0) (`x_refsource_MISC`)
- [https://github.com/sporkmonger/addressable/security/advisories/GHSA-fccw-gx6q-mh6c](https://github.com/sporkmonger/addressable/security/advisories/GHSA-fccw-gx6q-mh6c) (`x_refsource_CONFIRM`)
- [https://github.com/sporkmonger/addressable/commit/f44193750649a2e05f3971b46b19e9a3f19d35d7](https://github.com/sporkmonger/addressable/commit/f44193750649a2e05f3971b46b19e9a3f19d35d7) (`x_refsource_MISC`)

## [CVE-2026-141526](https://tracker.security.nixos.org/suggestions/by-id/83109) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-141526))

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Addressable: Regular Expression Denial of Service in Addressable templates with exploded variables next to other variables**
Addressable is an alternative implementation to the URI implementation that is part of Ruby's standard library. From 2.3.0 until 2.10.0, Addressable URI templates with exploded variables adjacent to other variables generate ambiguous regular expressions that can backtrack polynomially on MRI Ruby before 3.2 and JRuby. Calling Template#match or Template#extract with a crafted URI can cause uncontrolled resource consumption and denial of service. The remediation does not cover processor-supplied variable patterns or certain templates that combine exploded or multi-variable expressions with other expressions, which can remain polynomial on MRI Ruby before 3.3, JRuby, and TruffleRuby. This issue is fixed in version 2.10.0.

### References

- [https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0](https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0) (`x_refsource_MISC`)
- [https://github.com/sporkmonger/addressable/security/advisories/GHSA-xfg6-27c4-wr4r](https://github.com/sporkmonger/addressable/security/advisories/GHSA-xfg6-27c4-wr4r) (`x_refsource_CONFIRM`)
- [https://github.com/sporkmonger/addressable/commit/576662e4791df3cfd17c944041a98f516d3c0734](https://github.com/sporkmonger/addressable/commit/576662e4791df3cfd17c944041a98f516d3c0734) (`x_refsource_MISC`)

## [CVE-2026-141535](https://tracker.security.nixos.org/suggestions/by-id/83131) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-141535))

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Addressable URI#hostname strips brackets from hosts that aren't IP literals**
Addressable is an alternative implementation to the URI implementation that is part of Ruby's standard library. From 2.3.5 until 2.10.0, Addressable accepts bracketed non-IP hosts that are not IPv6 or IPvFuture literals, while Addressable::URI#hostname removes those brackets. Code that checks Addressable::URI#host but connects with Addressable::URI#hostname, including through Net::HTTP, can permit an unresolved bracketed value and then connect to the corresponding loopback or internal hostname. This issue is fixed in version 2.10.0.

### References

- [https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0](https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0) (`x_refsource_MISC`)
- [https://github.com/sporkmonger/addressable/security/advisories/GHSA-c7j3-jq7p-v3pr](https://github.com/sporkmonger/addressable/security/advisories/GHSA-c7j3-jq7p-v3pr) (`x_refsource_CONFIRM`)
- [https://github.com/sporkmonger/addressable/commit/b56b49d54f87887fa8f0e42216618eaa9af273de](https://github.com/sporkmonger/addressable/commit/b56b49d54f87887fa8f0e42216618eaa9af273de) (`x_refsource_MISC`)

## [CVE-2026-141538](https://tracker.security.nixos.org/suggestions/by-id/83142) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-141538))

**4.8 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Addressable URI userinfo setters store delimiters raw, so the serialized URI names a different host**
Addressable is an alternative implementation to the URI implementation that is part of Ruby's standard library. From 2.0.0 until 2.10.0, Addressable::URI#user=, #password=, #userinfo=, and matching Addressable::URI.new options store userinfo values without rejecting or encoding host-changing delimiters. Values containing /, ?, or # can end userinfo early when Addressable::URI#to_s serializes the URI. An application that validates the URI object but sends the serialized string can disclose headers or request bodies to an attacker-controlled host. This issue is fixed in version 2.10.0.

### References

- [https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0](https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0) (`x_refsource_MISC`)
- [https://github.com/sporkmonger/addressable/security/advisories/GHSA-qrq6-rcpx-pmm6](https://github.com/sporkmonger/addressable/security/advisories/GHSA-qrq6-rcpx-pmm6) (`x_refsource_CONFIRM`)
- [https://github.com/sporkmonger/addressable/commit/651722f370f679ce4cdf64ed1d2c9527d5e6958b](https://github.com/sporkmonger/addressable/commit/651722f370f679ce4cdf64ed1d2c9527d5e6958b) (`x_refsource_MISC`)

## [CVE-2026-141524](https://tracker.security.nixos.org/suggestions/by-id/82683) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-141524))

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Addressable::Template#match and #extract take variable names from the URI, so a URI can add or reassign variables**
Addressable is an alternative implementation to the URI implementation that is part of Ruby's standard library. From 2.3.0 until 2.10.0, Addressable::Template#match and #extract accept names supplied by an untrusted URI for unexploded semicolon, query, and continuation expressions instead of limiting matches to variables declared by the template. Variable addition affects the full range, while reassignment of another template variable and processor match or restore effects begin in 2.3.6. An attacker can add mapping keys, reassign a template variable's value, bypass a processor match restriction, or cause processor restore logic to act on a URI-supplied name. This issue is fixed in version 2.10.0.

### References

- [https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0](https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0) (`x_refsource_MISC`)
- [https://github.com/sporkmonger/addressable/security/advisories/GHSA-q5vw-6v74-fg2g](https://github.com/sporkmonger/addressable/security/advisories/GHSA-q5vw-6v74-fg2g) (`x_refsource_CONFIRM`)
- [https://github.com/sporkmonger/addressable/commit/de9e4048f65b2fed2ed6a0b020f41dad77fe53f5](https://github.com/sporkmonger/addressable/commit/de9e4048f65b2fed2ed6a0b020f41dad77fe53f5) (`x_refsource_MISC`)

## [CVE-2026-141527](https://tracker.security.nixos.org/suggestions/by-id/82651) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-141527))

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Addressable: Regular Expression Denial of Service in Addressable templates with literal text between expressions**
Addressable is an alternative implementation to the URI implementation that is part of Ruby's standard library. From 2.3.0 until 2.10.0, Addressable URI templates containing literal text between expressions generate ambiguous regular expressions when a preceding variable can also consume that literal text on MRI Ruby before 3.2 and JRuby. Calling Template#match or Template#extract with a crafted URI can cause polynomial backtracking and denial of service. The remediation does not cover processor-supplied variable patterns or certain templates that combine exploded or multi-variable expressions with other expressions, which can remain polynomial on MRI Ruby before 3.3, JRuby, and TruffleRuby. This issue is fixed in version 2.10.0.

### References

- [https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0](https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0) (`x_refsource_MISC`)
- [https://github.com/sporkmonger/addressable/security/advisories/GHSA-grhv-8jgq-r74x](https://github.com/sporkmonger/addressable/security/advisories/GHSA-grhv-8jgq-r74x) (`x_refsource_CONFIRM`)
- [https://github.com/sporkmonger/addressable/commit/576662e4791df3cfd17c944041a98f516d3c0734](https://github.com/sporkmonger/addressable/commit/576662e4791df3cfd17c944041a98f516d3c0734) (`x_refsource_MISC`)

## [CVE-2026-141537](https://tracker.security.nixos.org/suggestions/by-id/82971) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-141537))

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Addressable URI normalization takes quadratic time on long runs of combining marks**
Addressable is an alternative implementation to the URI implementation that is part of Ruby's standard library. From 2.0.0 until 2.10.0, Addressable performs Unicode normalization on attacker-controlled input with quadratic complexity when it contains long runs of combining marks. URI normalization, comparison, display, routing, template operations, and host processing by the pure-Ruby IDNA implementation can consume excessive CPU time when they handle crafted input, resulting in denial of service. Starting with version 2.2.5, the issue affects only Ruby runtimes whose String#unicode_normalize implementation has quadratic complexity. This issue is fixed in version 2.10.0.

### References

- [https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0](https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0) (`x_refsource_MISC`)
- [https://github.com/sporkmonger/addressable/security/advisories/GHSA-v6hg-69pc-4f3f](https://github.com/sporkmonger/addressable/security/advisories/GHSA-v6hg-69pc-4f3f) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/sporkmonger/addressable/commit/971be7cf4b484d4fed43dad57d5c8d967b5d08e6](https://github.com/sporkmonger/addressable/commit/971be7cf4b484d4fed43dad57d5c8d967b5d08e6) (`x_refsource_MISC`)

## [CVE-2026-141536](https://tracker.security.nixos.org/suggestions/by-id/82795) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-141536))

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Addressable URI#request_uri returns control characters unencoded with possible HTTP request splitting**
Addressable is an alternative implementation to the URI implementation that is part of Ruby's standard library. From 2.1.2 until 2.10.0, Addressable::URI#request_uri returns stored control characters and spaces without encoding them. An HTTP client that writes this value directly into an HTTP request line can allow an untrusted URI to terminate the line early and inject headers. With keep-alive, and depending on client and server behavior, the injected text could potentially begin an additional request on the same connection. This issue is fixed in version 2.10.0.

### References

- [https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0](https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0) (`x_refsource_MISC`)
- [https://github.com/sporkmonger/addressable/security/advisories/GHSA-qg8x-qm93-fw27](https://github.com/sporkmonger/addressable/security/advisories/GHSA-qg8x-qm93-fw27) (`x_refsource_CONFIRM`)
- [https://github.com/sporkmonger/addressable/commit/1a46f03d6e33c19399e947b13ee5aab5c3a7c586](https://github.com/sporkmonger/addressable/commit/1a46f03d6e33c19399e947b13ee5aab5c3a7c586) (`x_refsource_MISC`)

## [CVE-2026-141528](https://tracker.security.nixos.org/suggestions/by-id/82796) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-141528))

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Addressable: Regular Expression Denial of Service in Addressable templates with several variables**
Addressable is an alternative implementation to the URI implementation that is part of Ruby's standard library. From 2.3.0 until 2.10.0, Addressable URI templates can generate ambiguous regular expressions when a multi-variable expression is followed by comma-capable text, a variable name repeats within one expression, or adjacent expressions include one with several variables. Calling Template#match or Template#extract with a crafted URI can trigger excessive backtracking and denial of service on MRI Ruby before 3.2 and JRuby. MRI Ruby 3.2 and TruffleRuby 40.0 are additionally affected by the first two shapes, while MRI Ruby 3.3 and later is unaffected. The remediation does not cover processor-supplied variable patterns or certain combined exploded or multi-variable expression shapes that remain polynomial. This issue is fixed in version 2.10.0.

### References

- [https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0](https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0) (`x_refsource_MISC`)
- [https://github.com/sporkmonger/addressable/security/advisories/GHSA-xj9m-f88p-5j38](https://github.com/sporkmonger/addressable/security/advisories/GHSA-xj9m-f88p-5j38) (`x_refsource_CONFIRM`)
- [https://github.com/sporkmonger/addressable/commit/576662e4791df3cfd17c944041a98f516d3c0734](https://github.com/sporkmonger/addressable/commit/576662e4791df3cfd17c944041a98f516d3c0734) (`x_refsource_MISC`)

## [CVE-2026-141525](https://tracker.security.nixos.org/suggestions/by-id/82731) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-141525))

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Addressable: Regular Expression Denial of Service in Addressable templates on MRI Ruby 3.2 and TruffleRuby**
Addressable is an alternative implementation to the URI implementation that is part of Ruby's standard library. From 2.9.1 until 2.10.0, Addressable URI template regular expressions containing lookaround assertions can lose regular-expression memoization on MRI Ruby 3.2 and can backtrack on TruffleRuby 40.0. Calling Template#match or Template#extract with a crafted URI against an affected template can consume polynomial CPU time and cause denial of service. The remediation does not cover processor-supplied variable patterns or certain templates that combine exploded or multi-variable expressions with other expressions, which can remain polynomial on MRI Ruby before 3.3, JRuby, and TruffleRuby. This issue is fixed in version 2.10.0.

### References

- [https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0](https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0) (`x_refsource_MISC`)
- [https://github.com/sporkmonger/addressable/security/advisories/GHSA-jrfq-gw62-2f3j](https://github.com/sporkmonger/addressable/security/advisories/GHSA-jrfq-gw62-2f3j) (`x_refsource_CONFIRM`)
- [https://github.com/sporkmonger/addressable/commit/576662e4791df3cfd17c944041a98f516d3c0734](https://github.com/sporkmonger/addressable/commit/576662e4791df3cfd17c944041a98f516d3c0734) (`x_refsource_MISC`)

## [CVE-2026-141532](https://tracker.security.nixos.org/suggestions/by-id/82734) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-141532))

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Addressable URI#origin= takes the host from the userinfo**
Addressable is an alternative implementation to the URI implementation that is part of Ruby's standard library. From 2.4.0 until 2.10.0, Addressable::URI#origin= parses an assigned origin with a pattern that can take the host from colon-containing userinfo instead of from the authority. An application that validates the same string with Addressable::URI.parse but assigns it with origin= can check one host and use another. This issue is fixed in version 2.10.0.

### References

- [https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0](https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0) (`x_refsource_MISC`)
- [https://github.com/sporkmonger/addressable/security/advisories/GHSA-cwmp-x65r-27fv](https://github.com/sporkmonger/addressable/security/advisories/GHSA-cwmp-x65r-27fv) (`x_refsource_CONFIRM`)
- [https://github.com/sporkmonger/addressable/commit/56454dd45398d23402243e85ec860d8a6caedbd1](https://github.com/sporkmonger/addressable/commit/56454dd45398d23402243e85ec860d8a6caedbd1) (`x_refsource_MISC`)

## [CVE-2026-141531](https://tracker.security.nixos.org/suggestions/by-id/82855) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-141531))

**3.1 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Addressable display_uri shows a deceptive label boundary for a host label that decodes to U+3002**
Addressable is an alternative implementation to the URI implementation that is part of Ruby's standard library. From 2.0.0 until 2.10.0, Addressable::IDNA.to_unicode decodes an A-label whose Unicode form contains U+3002, and Addressable::URI#display_uri then shows a label boundary that is absent from the real host. With the native IDNA backend, re-parsing the displayed value can produce a different host. Labels to the right remain unchanged, so the display cannot impersonate a host outside the attacker's registrable domain unless a registry accepts a separator-containing registrable label. This issue is fixed in version 2.10.0.

### References

- [https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0](https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0) (`x_refsource_MISC`)
- [https://github.com/sporkmonger/addressable/security/advisories/GHSA-x378-rg7m-2c49](https://github.com/sporkmonger/addressable/security/advisories/GHSA-x378-rg7m-2c49) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/sporkmonger/addressable/commit/7212588b28b9fea6811dd456abc1da214cca6b6b](https://github.com/sporkmonger/addressable/commit/7212588b28b9fea6811dd456abc1da214cca6b6b) (`x_refsource_MISC`)

## [CVE-2026-141539](https://tracker.security.nixos.org/suggestions/by-id/82928) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-141539))

**4.8 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Addressable native IDNA backend truncates a host at a pct-encoded NUL when normalizing**
Addressable is an alternative implementation to the URI implementation that is part of Ruby's standard library. From 2.2.5 until 2.10.0, With the native IDNA backend, Addressable::URI#normalized_host passes a percent-encoded NUL after decoding to libidn, which truncates the remainder of the label. An application that checks the original host but uses normalize, origin, display_uri, or normalized_host can be made to send a request to a shortened host that it intended to block. This issue is fixed in version 2.10.0.

### References

- [https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0](https://github.com/sporkmonger/addressable/releases/tag/addressable-2.10.0) (`x_refsource_MISC`)
- [https://github.com/sporkmonger/addressable/security/advisories/GHSA-mrrj-5mhw-rcf2](https://github.com/sporkmonger/addressable/security/advisories/GHSA-mrrj-5mhw-rcf2) (`x_refsource_CONFIRM`)
- [https://github.com/sporkmonger/addressable/commit/19da0e8a2f4aed2328b25cbde83d7053890d8972](https://github.com/sporkmonger/addressable/commit/19da0e8a2f4aed2328b25cbde83d7053890d8972) (`x_refsource_MISC`)

## Affected packages

- `rubyPackages.addressable` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages.addressable+in%3Atitle))
  - 2.8.7@master
  - 2.8.7@release-26.05
  - 2.8.7@release-26.11
- `rubyPackages_3_3.addressable` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_3.addressable+in%3Atitle))
  - 2.8.7@release-26.05
- `rubyPackages_3_4.addressable` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_4.addressable+in%3Atitle))
  - 2.8.7@master
  - 2.8.7@release-26.05
  - 2.8.7@release-26.11
- `rubyPackages_4_0.addressable` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_4_0.addressable+in%3Atitle))
  - 2.8.7@master
  - 2.8.7@release-26.05
  - 2.8.7@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596616
