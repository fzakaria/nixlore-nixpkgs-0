From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/various: X-XSS-Protection is set against OWASP recommendation
Date: Sun, 31 Aug 2025 04:43:50 +0000
Message-ID: <438800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438800
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The X-XSS-Protection header has been deprecated by modern browsers and its use can introduce additional security issues on the client side. As such, it is recommended to set the header as `X-XSS-Protection: 0` in order to disable the XSS Auditor, and not allow it to take the default behavior of the browser handling the response. Please use `Content-Security-Policy` instead.

https://owasp.org/www-project-secure-headers/#x-xss-protection

- [x] nextcloud https://github.com/NixOS/nixpkgs/pull/438799
	- [x] Backport https://github.com/NixOS/nixpkgs/pull/442693
- [x] pleroma https://github.com/NixOS/nixpkgs/pull/439464
	- [x] Backport #439544
- [x] kanboard https://github.com/NixOS/nixpkgs/pull/439035 
	- [x] Backport #439324
- [x] grocy https://github.com/NixOS/nixpkgs/pull/439344
	- [x] Backport #439543
- [x] grav @rycee https://github.com/NixOS/nixpkgs/pull/439321
	- [x] Backport #439676
- [x] canaille https://github.com/NixOS/nixpkgs/pull/441451
	- [x] Backport https://github.com/NixOS/nixpkgs/pull/441591
- [x] grafana https://github.com/NixOS/nixpkgs/pull/438903
	- [x] Backport #439325
- [x] pixelfed https://github.com/NixOS/nixpkgs/pull/449589
	- [x]  Backport #449709

---
GitHub: https://github.com/NixOS/nixpkgs/issues/438800
