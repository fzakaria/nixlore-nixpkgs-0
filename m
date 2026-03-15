From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mealie: 3.9.2 -> 3.12.0
Date: Sun, 15 Mar 2026 20:41:44 +0000
Message-ID: <495881.c4063848825@nixpkgs.nixlore.dev>
In-Reply-To: <495881@nixpkgs.nixlore.dev>
References: <495881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495881#issuecomment-4063848825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build in CI

```
Running phase: unpackPhase
unpacking source archive /nix/store/gz0pg34aia4hwpxnzjiy4jilmc6j60vr-source/frontend
source root is frontend
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
yarn config v1.22.22
success Set "yarn-offline-mirror" to "/nix/store/7a2wxhmcbr9l7g9czj32vpvxa232c056-offline".
Done in 0.04s.
yarn install v1.22.22
[1/4] Resolving packages...
(node:55) [DEP0169] DeprecationWarning: `url.parse()` behavior is not standardized and prone to errors that have security implications. Use the WHATWG URL API instead. CVEs are not issued for `url.parse()` vulnerabilities.
(Use `node --trace-deprecation ...` to show where the warning was created)
[2/4] Fetching packages...
error Can't make a request in offline mode ("https://registry.yarnpkg.com/c12___c12_3.3.3.tgz")
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
error: Cannot build '/nix/store/n2i34xd69i0qrlfwzhkar25yc98mm6l0-mealie-frontend.drv'.
```
