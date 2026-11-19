From: "Aras14HD" <Aras14HD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.automx2: 2026.0 -> 2026.1
Date: Thu, 19 Nov 2026 08:55:03 +0000
Message-ID: <495360.r5971960400@nixpkgs.nixlore.dev>
In-Reply-To: <495360@nixpkgs.nixlore.dev>
References: <495360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495360#pullrequestreview-5971960400
X-GitHub-Login: Aras14HD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Add release note for breaking V2 JSON format. (described [here](https://rseichter.github.io/automx2/#_json))

From the changelog "Feature: Support LDAP servers in JSON-based seeding".

Might make sense to note, that it is a breaking change, perhaps "(breaking change in the JSON format)".

Change I'd do after updating to have access to the lastest release notes:
```diff
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -9,7 +9,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- `automx2` has been updated from 2026.0 to 2026.1, adding support for LDAP servers in JSON-based seeding. Said JSON-based format changed with that.
 
 ## Other Notable Changes {#sec-nixpkgs-release-27.05-notable-changes}
```
