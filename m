From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [26.05] php: 8.2.34 -> 8.2.35, 8.3.35 -> 8.3.36, 8.4.26 -> 8.4.27, 8.5.11 -> 8.5.12
Date: Thu, 22 Oct 2026 03:14:37 +0000
Message-ID: <576865.c6331785129@nixpkgs.nixlore.dev>
In-Reply-To: <576865@nixpkgs.nixlore.dev>
References: <576865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576865#issuecomment-6331785129
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/576865#issuecomment-6327806080
> why it does not appear as package?

Its hydra eval has some remained packages pending for build: https://hydra.nixos.org/eval/1830530#tabs-unfinished
https://github.com/user-attachments/assets/292d05bf-5059-4251-84c5-dae8a1eb26dd

`pkgs.php8*` themself already built: https://hydra.nixos.org/eval/1830530?filter=nixpkgs.php8
Also checkout https://nixpkgs-tracker.ocfox.me/?pr=576865 https://nixpk.gs/pr-tracker.html?pr=576865

You may also patch nixpkgs to apply this PR https://wiki.nixos.org/wiki/Nixpkgs/Patching_Nixpkgs and build for yourself.

---
> https://search.nixos.org/packages?channel=26.05&query=php85 -> shows still 8.5.12

I guess you mean 8.5.11
https://github.com/user-attachments/assets/62894c0a-0c97-4c81-8069-3089642667f5
search.nixos.org updates with nixpkgs branch regularly via https://github.com/NixOS/nixos-search/blob/1d7e7c3786e64f8c765d9844413da87445f90e83/.github/workflows/import-to-elasticsearch.yml, so there's a `Data from cd4ea8d5` which is a commit from 2 days ago: https://github.com/NixOS/nixpkgs/commits/cd4ea8d57de16f4810bc5f14207bac45fbf19f67
