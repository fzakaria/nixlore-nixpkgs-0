From: "MCB-SMART-BOY" <MCB-SMART-BOY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] neve: init at 3.0.0
Date: Wed, 15 Apr 2026 13:12:19 +0000
Message-ID: <510298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510298
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- update  from 1.0.0 to 3.0.0
- refresh  and 
- add  to  because vendored OpenSSL now requires it during build

## Testing
- nix --extra-experimental-features 'nix-command flakes' build ../nixpkgs#neve --no-link

---
GitHub: https://github.com/NixOS/nixpkgs/pull/510298
base-commit: 9502c8fcae3f0e1a1e9e5aa36da605eed7800ecf
