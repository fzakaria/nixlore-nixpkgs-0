From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nim: huge refactor of packages
Date: Thu, 19 Mar 2026 11:23:42 +0000
Message-ID: <496960.c4089449005@nixpkgs.nixlore.dev>
In-Reply-To: <496960@nixpkgs.nixlore.dev>
References: <496960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496960#issuecomment-4089449005
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nim_lk is broken when you run it augh... From a simple `nix build -f . nim_lk.src --no-link` Need a better system I feel, 
```
❯ nix run -f . nim_lk ./result | jq --sort-keys > pkgs/by-name/ni/nim_lk/lock.json
warning: ignoring the client-specified setting 'auto-optimise-store', because it is a restricted setting and you are not a trusted user
SIGSEGV: Illegal storage access. (Attempt to read from nil?)
[1]    31654 segmentation fault  nix run -f . nim_lk ./result |
       31655 done                jq --sort-keys > pkgs/by-name/ni/nim_lk/lock.json
```
