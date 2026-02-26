From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udisks: 2.11.0 -> 2.11.1
Date: Thu, 26 Feb 2026 03:25:09 +0000
Message-ID: <494134.c3963736051@nixpkgs.nixlore.dev>
In-Reply-To: <494134@nixpkgs.nixlore.dev>
References: <494134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494134#issuecomment-3963736051
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes are very minimal: https://github.com/storaged-project/udisks/compare/udisks-2.11.0...udisks-2.11.1

Upstream release notes:

> This is a bugfix release, fixing ATA USB device detection regression, leaking systemd inhibitors and missing polkit checks ([CVE-2026-26103](https://github.com/storaged-project/udisks/security/advisories/GHSA-c75h-phf8-ccjm), [CVE-2026-26104](https://github.com/storaged-project/udisks/security/advisories/GHSA-fcvx-497g-6xmw)).
