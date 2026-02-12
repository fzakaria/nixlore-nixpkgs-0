From: "perryrip" <perryrip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/caddy: Add enableACME option like in `services.nginx.virtualHosts.<name>`
Date: Thu, 12 Feb 2026 03:59:33 +0000
Message-ID: <489646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489646
X-GitHub-Login: perryrip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nginx has it and implementing it would mostly be copying and slightly changing a few lines of code and would make managing lots of services way easier without making compromises like putting multiple wildcards, specially if using lots of services and one or more depend on having subdomains

---
GitHub: https://github.com/NixOS/nixpkgs/issues/489646
