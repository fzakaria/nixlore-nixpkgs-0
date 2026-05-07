From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fakecloud: init at 0.13.3, buildGithubBinary: init
Date: Thu, 07 May 2026 16:35:31 +0000
Message-ID: <517036.c4399045880@nixpkgs.nixlore.dev>
In-Reply-To: <517036@nixpkgs.nixlore.dev>
References: <517036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517036#issuecomment-4399045880
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517036`
Commit: `25f55a0e0b0295910d6a0a868c2a31a5fe5fdf71`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- fakecloud

---

Error logs: `x86_64-linux`

fakecloud
<pre> &#x27;libs&#x27;: [PosixPath(&#x27;/nix/store/sanx9fg8mry8mq92zhlm5qvb83qlxrlx-gcc-15.2.0/lib&#x27;),
          PosixPath(&#x27;/nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib&#x27;)],
 &#x27;paths&#x27;: [PosixPath(&#x27;/nix/store/dril2lspspdz5jalzjdz59x9s43dc6sz-fakecloud-0.13.3&#x27;)],
 &#x27;preserve_origin&#x27;: False,
 &#x27;recursive&#x27;: True,
 &#x27;runtime_dependencies&#x27;: [],
 &#x27;structured_logs&#x27;: False}
setting interpreter of /nix/store/dril2lspspdz5jalzjdz59x9s43dc6sz-fakecloud-0.13.3/bin/fakecloud
searching for dependencies of /nix/store/dril2lspspdz5jalzjdz59x9s43dc6sz-fakecloud-0.13.3/bin/fakecloud
    libssl.so.3 -&gt; not found!
    libcrypto.so.3 -&gt; not found!
    libz.so.1 -&gt; not found!
    libgcc_s.so.1 -&gt; found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
auto-patchelf: 3 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libssl.so.3 wanted by /nix/store/dril2lspspdz5jalzjdz59x9s43dc6sz-fakecloud-0.13.3/bin/fakecloud
error: auto-patchelf could not satisfy dependency libcrypto.so.3 wanted by /nix/store/dril2lspspdz5jalzjdz59x9s43dc6sz-fakecloud-0.13.3/bin/fakecloud
error: auto-patchelf could not satisfy dependency libz.so.1 wanted by /nix/store/dril2lspspdz5jalzjdz59x9s43dc6sz-fakecloud-0.13.3/bin/fakecloud
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing=&quot;foo.so.1 bar.so etc.so&quot;`.</pre>
