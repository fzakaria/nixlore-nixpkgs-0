From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] minimal-bootstrap: Minor improvements
Date: Fri, 06 Mar 2026 07:33:12 +0000
Message-ID: <496543.c4010086892@nixpkgs.nixlore.dev>
In-Reply-To: <496543@nixpkgs.nixlore.dev>
References: <496543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496543#issuecomment-4010086892
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jopejoe1 could you re-add this to the merge queue please? The failure appears unrelated to these changes:

```plain
 at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/pkgs/top-level/aliases.nix:293:29:
          292|   anew = throw "'anew' has been removed, as it has been unmaintained upstream since March 2022"; # Added 2026-01-01
          293|   ansible-language-server = throw "ansible-language-server was removed, because it was unmaintained in nixpkgs."; # Added 2025-09-24
             |                             ^
          294|   ansible-later = throw "ansible-later has been discontinued. The author recommends switching to ansible-lint"; # Added 2025-08-24

       error: ansible-language-server was removed, because it was unmaintained in nixpkgs.
```
