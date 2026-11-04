From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: crewai: CVE-2026-120630
Date: Wed, 04 Nov 2026 08:10:26 +0000
Message-ID: <583054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583054
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3306)

## [CVE-2026-120630](https://tracker.security.nixos.org/suggestions/by-id/65080) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-120630))

**CVE-2026-120630**
CrewAI contains an SSRF vulnerability caused by its SSRF guard and HTTP client, which both miss malicious content in URLs by checking opposite content passed to it, enabling any request that injects a malicious URL to perform SSRF, such as with the ScrapWebsiteTool.

### References

- https://docs.crewai.com/v1.15.16/en/tools/web-scraping/scrapewebsitetool
- https://www.badcast.dev/blog/parser-differential-ssrf-ai-agents/
- https://github.com/crewAIInc/crewAI/pull/6981

### Additional comment
```
Needs a backport
```
## Affected packages

- `crewai` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+crewai+in%3Atitle+-%3E+in%3Atitle))
  - 1.15.18@master
  - 1.14.4@release-26.05
- `pkgsRocm.crewai` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.crewai+in%3Atitle+-%3E+in%3Atitle))
  - 1.15.18@master
  - 1.14.4@release-26.05
- `python313Packages.crewai` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.crewai+in%3Atitle+-%3E+in%3Atitle))
  - 1.15.18@master
  - 1.14.4@release-26.05
- `python314Packages.crewai` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.crewai+in%3Atitle+-%3E+in%3Atitle))
  - 1.15.18@master
  - 1.14.4@release-26.05

## Affected package maintainers

@liberodark

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583054
