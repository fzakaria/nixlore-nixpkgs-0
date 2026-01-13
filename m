From: "n3tshift" <n3tshift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssh: compile and install contrib GTK3 askpass
Date: Tue, 13 Jan 2026 19:17:06 +0000
Message-ID: <479786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479786
X-GitHub-Login: n3tshift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

initially done as a separate package on https://github.com/NixOS/nixpkgs/pull/478773

main reasoning for the change is:

1. it uses the official openssh (contrib) sources;
2. the package uses the contrib `ssh-copy-id` too;
3. doesn't rely on 3rd-party github projects;
4. looks more modern than the likes of x11_ssh_askpass;
5. other distros such as alpine provide it as well

still in the process of learning so not sure if this is the right approach of tackling this, but works in my box

---
GitHub: https://github.com/NixOS/nixpkgs/pull/479786
base-commit: 96755e02b965cef5033300fe7f3ad4cb847b0d6f
