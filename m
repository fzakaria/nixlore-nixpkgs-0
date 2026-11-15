From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-sstp: fix CVE-2026-91838, drop knownVulnerabilities
Date: Sun, 15 Nov 2026 23:13:57 +0000
Message-ID: <575922.c6902993849@nixpkgs.nixlore.dev>
In-Reply-To: <575922@nixpkgs.nixlore.dev>
References: <575922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575922#issuecomment-6902993849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[4](https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/43767600757/job/132976163359#step:6:1146)
  building '/nix/store/0gh7r262ij0xad6ncj3d0phmkwy5h6z8-4b61bab805b779b68918846fa7b76c6e68737f95.patch.drv'...
  4b61bab805b779b68918846fa7b76c6e68737f95.patch> 
  4b61bab805b779b68918846fa7b76c6e68737f95.patch> trying https://gitlab.gnome.org/GNOME/network-manager-sstp/-/commit/4b61bab805b779b68918846fa7b76c6e68737f95.patch
  4b61bab805b779b68918846fa7b76c6e68737f95.patch>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
  4b61bab805b779b68918846fa7b76c6e68737f95.patch>                                  Dload  Upload  Total   Spent   Left   Speed
  4b61bab805b779b68918846fa7b76c6e68737f95.patch> 
  4b61bab805b779b68918846fa7b76c6e68737f95.patch>   0      0   0      0   0      0      0      0                              0
  4b61bab805b779b68918846fa7b76c6e68737f95.patch> 100   4540   0   4540   0      0  19684      0                              0
  4b61bab805b779b68918846fa7b76c6e68737f95.patch> 100   4540   0   4540   0      0  19682      0                              0
  4b61bab805b779b68918846fa7b76c6e68737f95.patch> 100   4540   0   4540   0      0  19682      0                              0
  error: hash mismatch in fixed-output derivation '/nix/store/0gh7r262ij0xad6ncj3d0phmkwy5h6z8-4b61bab805b779b68918846fa7b76c6e68737f95.patch.drv':
           specified: sha256-7LZO5Ec/5HZYdZ6bPXSOYmxIgRPtu2QLbFltUF9UF04=
              got:    sha256-CvSAbRXQ8EGf8BTFg2CfJvnYgUoyCFkqYiteG9o7z10=
```
