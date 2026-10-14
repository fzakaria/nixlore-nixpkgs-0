From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gitea service module proposal: Add "openFirewall" support
Date: Wed, 14 Oct 2026 14:36:20 +0000
Message-ID: <574024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574024
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Certain NixOS services provide a convenient option to open firewall ports without the need to explicitly specify the port numbers. One example is `services.calibre-web.openFirewall = true;`. I propose adding a similar functionality to Gitea, via a new boolean option `services.gitea.openFirewall`.

@techknowlogick @SuperSandro2000 Is this something you consider worthwhile, or is it just me? I don't expect the Gitea HTTP or SSH ports to change frequently, given that this affects Git remote URLs for all users, but both HTTP_PORT and SSH_PORT are user-configurable options.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574024
