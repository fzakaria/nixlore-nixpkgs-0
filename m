From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl-impersonate: fix on darwin
Date: Fri, 06 Feb 2026 10:11:47 +0000
Message-ID: <487537.c3859372845@nixpkgs.nixlore.dev>
In-Reply-To: <487537@nixpkgs.nixlore.dev>
References: <487537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487537#issuecomment-3859372845
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running VM tests and a build at the same time doesn't work for some reason, will repost soon

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 487537 --package curl-impersonate --package curl-impersonate.passthru.tests.curl-impersonate`
Commit: `a2ce28aa7f311d3befe30c27b3dae6a367b9cf7b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- curl-impersonate.passthru.tests.curl-impersonate

  :white_check_mark: 2 packages built:

- curl-impersonate
- curl-impersonate.dev (curl-impersonate.dev.dev)

---
### `aarch64-linux`

  :x: 1 package failed to build:

- curl-impersonate.passthru.tests.curl-impersonate

  :white_check_mark: 2 packages built:

- curl-impersonate
- curl-impersonate.dev (curl-impersonate.dev.dev)

---
### `x86_64-darwin`

  :x: 3 packages failed to build:

- curl-impersonate
- curl-impersonate.dev (curl-impersonate.dev.dev)
- curl-impersonate.passthru.tests.curl-impersonate

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- curl-impersonate.passthru.tests.curl-impersonate

  :white_check_mark: 2 packages built:

- curl-impersonate
- curl-impersonate.dev (curl-impersonate.dev.dev)

---

Error logs: `x86_64-linux`

curl-impersonate.passthru.tests.curl-impersonate
<pre>subtest: Wait for web server
web: waiting for unit nginx.service
web: (finished: waiting for unit nginx.service, in 0.05 seconds)
web: waiting for TCP port 443 on localhost
web # Connection to localhost (::1) 443 port [tcp/https] succeeded!
web: (finished: waiting for TCP port 443 on localhost, in 0.07 seconds)
(finished: subtest: Wait for web server, in 0.12 seconds)
subtest: Run curl-impersonate tests
curl: must succeed: /nix/store/mpc3nnxlc7pp8pccx438yd7cg0wzdnvc-curl-impersonate-test
curl # + export PATH=/nix/store/x12lw455sq6qy2wcya85d7rb88ybc3df-bash-interactive-5.3p9/bin:/nix/store/i2vmgx46q9hd3z6rigaiman3wl3i2gc4-coreutils-9.9/bin:/nix/store/7n1h5a6pabzkwb81wbwygicv0lk126ql-python3.13-pytest-8.4.2/bin:/nix/store/yy6515fdq151vp6mxdlskml5jm0lma02-nghttp2-1.67.1/bin:/nix/store/snynhcs9llh0qhm7r4gz9d3lnwwxydik-tcpdump-4.99.6/bin
curl # + PATH=/nix/store/x12lw455sq6qy2wcya85d7rb88ybc3df-bash-interactive-5.3p9/bin:/nix/store/i2vmgx46q9hd3z6rigaiman3wl3i2gc4-coreutils-9.9/bin:/nix/store/7n1h5a6pabzkwb81wbwygicv0lk126ql-python3.13-pytest-8.4.2/bin:/nix/store/yy6515fdq151vp6mxdlskml5jm0lma02-nghttp2-1.67.1/bin:/nix/store/snynhcs9llh0qhm7r4gz9d3lnwwxydik-tcpdump-4.99.6/bin
curl # + export PYTHONPATH=/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/site-packages:/nix/store/bdyka6dsdzj58r53a7pbmkzbss08b402-python3.13-pyyaml-6.0.3/lib/python3.13/site-packages:/nix/store/9lnfjnr589427r6p1pw1b34c10qm0kyj-python3.13-pytest-asyncio-1.3.0/lib/python3.13/site-packages:/nix/store/lkv6grasjjrvwcmzfjp3jlr2qz67cc63-python3.13-dpkt-1.9.8/lib/python3.13/site-packages:/nix/store/iw64gv97ai1q0ga3x9jw0w4y55y72a23-python3.13-ts1-signatures-0-unstable-2024-08-10/lib/python3.13/site-packages
curl # + PYTHONPATH=/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/site-packages:/nix/store/bdyka6dsdzj58r53a7pbmkzbss08b402-python3.13-pyyaml-6.0.3/lib/python3.13/site-packages:/nix/store/9lnfjnr589427r6p1pw1b34c10qm0kyj-python3.13-pytest-asyncio-1.3.0/lib/python3.13/site-packages:/nix/store/lkv6grasjjrvwcmzfjp3jlr2qz67cc63-python3.13-dpkt-1.9.8/lib/python3.13/site-packages:/nix/store/iw64gv97ai1q0ga3x9jw0w4y55y72a23-python3.13-ts1-signatures-0-unstable-2024-08-10/lib/python3.13/site-packages
curl # + mkdir -p usr/bin usr/lib
curl # + cp -rs /nix/store/0migcsxiy3v0alpgk8c527mpzzkphbyd-curl-impersonate-1.4.2/bin /nix/store/0migcsxiy3v0alpgk8c527mpzzkphbyd-curl-impersonate-1.4.2/lib /nix/store/qiq4lf4fnhab96sjkafa9jdk489x55zp-minicurl/bin usr/
curl # + cp -r /nix/store/zksdd60db2qyw9q8x4vkib9569g4b5cr-source/tests ./
curl # + cd tests
curl # + pytest . --install-dir ../usr --capture-interface eth1 --exitfirst -k &#x27;not test_http2_headers&#x27;
curl # [   18.967183] virtio_net virtio6 eth1: entered promiscuous mode
web # [   19.059784] nginx[818]: 2026/02/06 10:11:39 [error] 818#818: *3 &quot;/nix/store/z8hsy30qjf1d5ak93kjlkmhms5h4ncr2-nginx-1.28.0/html/en-US/index.html&quot; is not found (2: No such file or directory), client: 192.168.1.1, server: curl-impersonate.nixos.test, request: &quot;GET /en-US/ HTTP/2.0&quot;, host: &quot;www.mozilla.org&quot;</pre>

---

Error logs: `x86_64-darwin`

curl-impersonate
<pre>		-DCMAKE_CXX_FLAGS=&quot;  -Wno-macro-redefined&quot; \
		-DCMAKE_CXX_COMPILER=clang++ \
		-DCMAKE_C_COMPILER=clang \
		-DCMAKE_SYSTEM_NAME=$system_name \
		-DCMAKE_SYSTEM_PROCESSOR=x86_64 \
		$cmake_osx_flags \
		-GNinja \
		..
ninja -j4 crypto ssl
# Fix the directory structure so that curl can compile against it.
# See: https://everything.curl.dev/build/boringssl.html
mkdir -p /nix/var/nix/builds/nix-48507-866114502/source/boringssl-673e61fc215b178a90c0e67858bbf162c8158993/lib
cp ssl/libssl.a /nix/var/nix/builds/nix-48507-866114502/source/boringssl-673e61fc215b178a90c0e67858bbf162c8158993/lib
cp crypto/libcrypto.a /nix/var/nix/builds/nix-48507-866114502/source/boringssl-673e61fc215b178a90c0e67858bbf162c8158993/lib
-- The C compiler identification is Clang 21.1.8
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/2g5sj60rd069ibv300i35yn5l4x967rm-clang-wrapper-21.1.8/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done</pre>
