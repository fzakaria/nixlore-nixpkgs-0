From: "kenshineto" <kenshineto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unofficial-homestuck-collection: upgrade Electron requirement to 14
Date: Mon, 25 May 2026 20:40:37 +0000
Message-ID: <523535.c4537106092@nixpkgs.nixlore.dev>
In-Reply-To: <523535@nixpkgs.nixlore.dev>
References: <523535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523535#issuecomment-4537106092
X-GitHub-Login: kenshineto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523535`
Commit: `abd99911445e0e43c14202a1ed7037acc4a6675a`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- unofficial-homestuck-collection

---

Error logs: `x86_64-linux`

unofficial-homestuck-collection
<pre>applying patch /nix/store/yfds5jqdx8jmbw8aimwzfp2ri6jb78r3-0004-Upgrade-Electron-14-to-force-removal-of-remote-module.patch
patching file package.json
patching file src/background.js
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
yarn config v1.22.22
success Set &quot;ignore-engines&quot; to &quot;true&quot;.
Done in 0.08s.
yarn config v1.22.22
success Set &quot;yarn-offline-mirror&quot; to &quot;/nix/store/562rxnkz84vcxavmy394m1ac872vvanj-offline&quot;.
Done in 0.06s.
yarn install v1.22.22
[1/4] Resolving packages...
(node:73) [DEP0169] DeprecationWarning: `url.parse()` behavior is not standardized and prone to errors that have security implications. Use the WHATWG URL API instead. CVEs are not issued for `url.parse()` vulnerabilities.
(Use `node --trace-deprecation ...` to show where the warning was created)
error Couldn&#x27;t find any versions for &quot;electron&quot; that matches &quot;^14.2.9&quot; in our cache (possible versions are &quot;&quot;). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
</pre>
