From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-relevant-history: standardize version format; add updateScript
Date: Mon, 22 Sep 2025 22:13:31 +0000
Message-ID: <444752.c3321658565@nixpkgs.nixlore.dev>
In-Reply-To: <444752@nixpkgs.nixlore.dev>
References: <444752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444752#issuecomment-3321658565
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much!

I tried running the script locally and it seemed to have changed the version number:

```console
nix-shell -p nix-update --run "nix-update git-relevant-history"
```

```diff
modified   pkgs/by-name/gi/git-relevant-history/package.nix
@@ -9,7 +9,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "git-relevant-history";
-  version = "1.0.0-unstable-2022-09-15";
+  version = "1.0.0";
   format = "setuptools";
   src = fetchFromGitHub {
     owner = "rainlabs-eu";
```

Can we do something about this?
