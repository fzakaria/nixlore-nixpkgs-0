From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTest no longer evaluates in 25.11
Date: Wed, 03 Dec 2025 16:04:38 +0000
Message-ID: <467522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467522
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of 25.11, `pkgs.nixosTest` shows the error:
```
       error: 'nixosTest' has been renamed to/replaced by 'testers.nixosTest'
```
When I change the code from `pkgs.nixosTest` to `pkgs.testers.nixosTest`, I see:
```
       error: Module `:anon-8:anon-1' has an unsupported attribute `_prefix'. This is caused by introducing a top-level `config' or `options' attribute. Add configuration attributes immediately on the top level instead, or move all of them (namely: _prefix documentation lib specialArgs) into the explicit `config' attribute.
```

I've seen this error before, when indeed I had done what the error suggests, but that's not the case this time.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/467522
