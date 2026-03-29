From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Confusing systemd package inputs
Date: Sun, 29 Mar 2026 18:51:14 +0000
Message-ID: <504776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504776
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently there are (as far as I have found) 47 packages with argument `withSystemd`, 27 with `systemdSupport`, 12 with `enableSystemd`, and 5 with `useSystemd`.

According to this response on discourse https://discourse.nixos.org/t/why-does-nixpkgs-config-exist/61456/6 a reason to have nixpkgs config option is to have consistent option across the board. Following this reasoning, I think it is good to create a global nixpkgs option to configure all these systemd dependent packages with a consistent naming so one can turn it off to use with projects like sixos https://codeberg.org/amjoseph/sixos where systemd is not used.

Is this approach a good idea? I can do the refactoring.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504776
