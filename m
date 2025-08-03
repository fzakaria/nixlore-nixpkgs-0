From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: Support `prune` option in Grafana's provisioning
Date: Sun, 03 Aug 2025 05:54:00 +0000
Message-ID: <430532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430532
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can configure Grafana to automatically delete provisioned data sources when they’re removed from the provisioning file. To do so, add `prune: true` to the root of your data source provisioning file. With this configuration, Grafana also removes the provisioned data sources if you remove the provisioning file entirely.

https://grafana.com/docs/grafana/latest/administration/provisioning/

Maintainer ping: @diniamo @Ma27 @SuperSandro2000

---
GitHub: https://github.com/NixOS/nixpkgs/issues/430532
