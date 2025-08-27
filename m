From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMavenPackage: use generate-cacerts.pl to populate trust store
Date: Wed, 27 Aug 2025 21:30:41 +0000
Message-ID: <437528.c3229800438@nixpkgs.nixlore.dev>
In-Reply-To: <437528@nixpkgs.nixlore.dev>
References: <437528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437528#issuecomment-3229800438
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I applied your changes as a [patch to my branch](https://github.com/NixOS/nixpkgs/commit/8ff3ca99f7e29b03683400fb71079ec12461d1b5)...

Building worked!  LGTM! 🥳

There was some keytool noise as it added each cert, not sure if you want to pipe that to /dev/null or just leave it since this scenario will be a pretty rare.

"Certificate was added to keystore"
```
building '/nix/store/4rasijmwlnhmf9fx0y2qvpbfsnmvnxsn-test-project-1.2.3-maven-deps.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/5v5za8wgwc50zsac40rk068v6jfy9i4a-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
using /nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt as trust store
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore

Warning:
The input uses the SHA1withRSA signature algorithm which is considered a security risk.
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
Certificate was added to keystore
[INFO] Scanning for projects...
```
