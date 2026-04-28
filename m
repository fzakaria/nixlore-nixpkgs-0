From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Option "services.automx2.domain" should support a list of strings
Date: Tue, 28 Apr 2026 13:19:40 +0000
Message-ID: <514419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514419
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [automx2 service configuration](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/mail/automx2.nix) currently defines the `domain` option as type string. However, automx2 is designed to provide data for multiple independent domains, so the service option should allow for a list of strings. This also implies that the generated NGINX virtual hosts need to cover a list of domains instead of just a single one.

As a side note, the underlying Python package is out of date. The current release is automx2 version 2026.2.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514419
