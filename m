From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/drupal: add supoort for private file directories
Date: Fri, 18 Jul 2025 23:16:25 +0000
Message-ID: <426519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426519
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Drupal module doesn't have a setting that allows users to make and manage a private files directory. According to Drupal's docs, this directory should be outside of webroot, and discoverable and writable by the webserver.

A suggestion that @freelock made was to put the private files directory inside of the state directory. I think that this would work, provided that the directory is given the right permissions.

This feature will be required as a security and privacy measure to make it so the Drupal website in question can access-lock certain uploads at the application layer.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/426519
