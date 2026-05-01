From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tshark: fix hash
Date: Fri, 01 May 2026 06:32:59 +0000
Message-ID: <515269.c4358164872@nixpkgs.nixlore.dev>
In-Reply-To: <515269@nixpkgs.nixlore.dev>
References: <515269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515269#issuecomment-4358164872
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff obtained:

```diff
diff -ur /nix/store/fq34vnclakpnc7jf83pzzj8i59hjs556-source/tools/make-version.py /nix/store/qh08p96kavcxxw8spdqva0ip7svahc5x-source/tools/make-version.py
--- /nix/store/fq34vnclakpnc7jf83pzzj8i59hjs556-source/tools/make-version.py    1970-01-01 03:00:01.000000000 +0300
+++ /nix/store/qh08p96kavcxxw8spdqva0ip7svahc5x-source/tools/make-version.py    1970-01-01 03:00:01.000000000 +0300
@@ -49,7 +49,7 @@
 # git archive did not replace the $Format string, which
 # means that this not a git archive.
 GIT_EXPORT_SUBST_H = 'b40c46f8386770910317bea2e9187b835502d1b4'
-GIT_EXPORT_SUBST_D = 'tag: v4.6.5, refs/merge-requests/24673/head, refs/keep-around/b40c46f8386770910317bea2e9187b835502d1b4, release-4.6, refs/environments/windows-package/deployments/3450, refs/environments/windows-package/deployments/3449, refs/environments/macos-package/deployments/3451'
+GIT_EXPORT_SUBST_D = 'tag: v4.6.5, refs/merge-requests/24673/head, refs/keep-around/b40c46f8386770910317bea2e9187b835502d1b4, refs/environments/windows-package/deployments/3450, refs/environments/windows-package/deployments/3449, refs/environments/macos-package/deployments/3451'
 IS_GIT_ARCHIVE = not GIT_EXPORT_SUBST_H.startswith('$Format')
```
