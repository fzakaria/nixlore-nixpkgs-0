From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking issue: unstable PR URLs
Date: Tue, 02 Jun 2026 15:09:05 +0000
Message-ID: <527175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527175
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR functionality can be disabled on a repo, making patches inaccessible.
Example:
* #527168

This goes against nixpkgs guidelines that require a stable URL or vendoring otherwise.


```
rg 'url.*/pull/' -g '*.nix'
```
returns 138 results

---
GitHub: https://github.com/NixOS/nixpkgs/issues/527175
