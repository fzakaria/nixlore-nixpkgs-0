From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-05-04 -> 0-unstable-2026-06-05, chromium-hsts-preload-list: init at 151.0.7891.2
Date: Thu, 04 Jun 2026 17:31:54 +0000
Message-ID: <528042.c4624628165@nixpkgs.nixlore.dev>
In-Reply-To: <528042@nixpkgs.nixlore.dev>
References: <528042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528042#issuecomment-4624628165
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528042`
Commit: [`9686cda7479ec8046df3c13a45faf68c6079643f`](https://github.com/NixOS/nixpkgs/commit/9686cda7479ec8046df3c13a45faf68c6079643f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9686cda7479ec8046df3c13a45faf68c6079643f..pull/528042/head))
Merge: [`cc3d19cfe16ae2b611c075e27e09bf6e269dd5c1`](https://github.com/NixOS/nixpkgs/commit/cc3d19cfe16ae2b611c075e27e09bf6e269dd5c1)

Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/26968082439

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ladybird

---

ladybird
<pre>---
&gt; version = &quot;0.1.6&quot;
1447c934
&lt; checksum = &quot;11532158c46691caf0f2593ea8358fed6bbf68a0315e80aae9bd41fbade684a1&quot;
---
&gt; checksum = &quot;d71e5d6e06ab090c67b5e44993ec16b72dcbaabc526db883a360057678b48502&quot;
1462,1463d948
&lt;  &quot;yoke&quot;,
&lt;  &quot;zerofrom&quot;,

ERROR: cargoHash or cargoSha256 is out of date

Cargo.lock is not the same in /build/cargo-deps-vendor

To fix the issue:
1. Set cargoHash/cargoSha256 to an empty string: `cargoHash = &quot;&quot;;`
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &quot;got: sha256-...&quot; value back into the cargoHash field
   You should have: cargoHash = &quot;sha256-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX=&quot;;
</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ladybird

---

ladybird
<pre>---
&gt; version = &quot;0.1.6&quot;
1447c934
&lt; checksum = &quot;11532158c46691caf0f2593ea8358fed6bbf68a0315e80aae9bd41fbade684a1&quot;
---
&gt; checksum = &quot;d71e5d6e06ab090c67b5e44993ec16b72dcbaabc526db883a360057678b48502&quot;
1462,1463d948
&lt;  &quot;yoke&quot;,
&lt;  &quot;zerofrom&quot;,

ERROR: cargoHash or cargoSha256 is out of date

Cargo.lock is not the same in /build/cargo-deps-vendor

To fix the issue:
1. Set cargoHash/cargoSha256 to an empty string: `cargoHash = &quot;&quot;;`
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &quot;got: sha256-...&quot; value back into the cargoHash field
   You should have: cargoHash = &quot;sha256-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX=&quot;;
</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
