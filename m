From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immichframe: refactor into one derivation, 1.0.33.0 -> 1.0.35.0
Date: Fri, 10 Jul 2026 21:22:45 +0000
Message-ID: <540204.c4939643671@nixpkgs.nixlore.dev>
In-Reply-To: <540204@nixpkgs.nixlore.dev>
References: <540204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540204#issuecomment-4939643671
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540204 --additional-package immichframe.tests`
Commit: `651e439f9d9efc27afbc43112728943bcb51b5f0`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- immichframe.tests.immichframe

  :white_check_mark: 1 package built:

- immichframe

---

immichframe.tests.immichframe
<pre>machine # [ 3597.354969] ImmichFrame.WebApi[1582]: 26-07-10 21:22:39 info: System.Net.Http.HttpClient.ImmichApiAccountClient.LogicalHandler[100] Start processing HTTP request GET http://localhost:2283/api/assets/09320ee9-508c-4462-8103-877ce9fb438b/thumbnail?key=&amp;size=preview
machine # [ 3597.369538] ImmichFrame.WebApi[1582]: 26-07-10 21:22:39 info: System.Net.Http.HttpClient.ImmichApiAccountClient.ClientHandler[100] Sending HTTP request GET http://localhost:2283/api/assets/09320ee9-508c-4462-8103-877ce9fb438b/thumbnail?key=&amp;size=preview
machine # [ 3597.404863] ImmichFrame.WebApi[1582]: 26-07-10 21:22:39 info: System.Net.Http.HttpClient.ImmichApiAccountClient.ClientHandler[101] Received HTTP response headers after 50.4784ms - 200
machine # [ 3597.409445] ImmichFrame.WebApi[1582]: 26-07-10 21:22:39 info: System.Net.Http.HttpClient.ImmichApiAccountClient.LogicalHandler[101] End processing HTTP request after 50.6346ms - 200
machine # [ 3597.497980] ImmichFrame.WebApi[1582]: 26-07-10 21:22:39 info: System.Net.Http.HttpClient.ImmichApiAccountClient.LogicalHandler[100] Start processing HTTP request GET http://localhost:2283/api/albums?assetId=09320ee9-508c-4462-8103-877ce9fb438b
machine # [ 3597.504264] ImmichFrame.WebApi[1582]: 26-07-10 21:22:39 info: System.Net.Http.HttpClient.ImmichApiAccountClient.ClientHandler[100] Sending HTTP request GET http://localhost:2283/api/albums?assetId=09320ee9-508c-4462-8103-877ce9fb438b
machine # [ 3597.550262] ImmichFrame.WebApi[1582]: 26-07-10 21:22:39 info: System.Net.Http.HttpClient.ImmichApiAccountClient.ClientHandler[101] Received HTTP response headers after 50.7151ms - 200
machine # [ 3597.555327] ImmichFrame.WebApi[1582]: 26-07-10 21:22:39 info: System.Net.Http.HttpClient.ImmichApiAccountClient.LogicalHandler[101] End processing HTTP request after 50.8357ms - 200
machine # [ 3597.634125] ImmichFrame.WebApi[1582]: 26-07-10 21:22:39 info: System.Net.Http.HttpClient.ImmichApiAccountClient.LogicalHandler[100] Start processing HTTP request GET http://localhost:2283/api/assets/09320ee9-508c-4462-8103-877ce9fb438b
machine # [ 3597.643199] ImmichFrame.WebApi[1582]: 26-07-10 21:22:39 info: System.Net.Http.HttpClient.ImmichApiAccountClient.ClientHandler[100] Sending HTTP request GET http://localhost:2283/api/assets/09320ee9-508c-4462-8103-877ce9fb438b
machine # [ 3597.687378] ImmichFrame.WebApi[1582]: 26-07-10 21:22:39 info: System.Net.Http.HttpClient.ImmichApiAccountClient.ClientHandler[101] Received HTTP response headers after 46.4559ms - 200
machine # [ 3597.691889] ImmichFrame.WebApi[1582]: 26-07-10 21:22:39 info: System.Net.Http.HttpClient.ImmichApiAccountClient.LogicalHandler[101] End processing HTTP request after 52.7536ms - 200
machine # [ 3597.780280] ImmichFrame.WebApi[1582]: 26-07-10 21:22:39 info: System.Net.Http.HttpClient.ImmichApiAccountClient.LogicalHandler[100] Start processing HTTP request GET http://localhost:2283/api/faces?id=09320ee9-508c-4462-8103-877ce9fb438b
machine # [ 3597.785538] ImmichFrame.WebApi[1582]: 26-07-10 21:22:39 info: System.Net.Http.HttpClient.ImmichApiAccountClient.ClientHandler[100] Sending HTTP request GET http://localhost:2283/api/faces?id=09320ee9-508c-4462-8103-877ce9fb438b
machine # [ 3597.821372] ImmichFrame.WebApi[1582]: 26-07-10 21:22:39 info: System.Net.Http.HttpClient.ImmichApiAccountClient.ClientHandler[101] Received HTTP response headers after 44.9842ms - 200
machine # [ 3597.825715] ImmichFrame.WebApi[1582]: 26-07-10 21:22:39 info: System.Net.Http.HttpClient.ImmichApiAccountClient.LogicalHandler[101] End processing HTTP request after 47.7756ms - 200
timeout reached; test terminating...
kill QemuMachine (pid 47)
machine # qemu-system-x86_64: terminating on signal 15 from pid 41 (/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/bin/python3.14)
Terminated                 /nix/store/hc60sh5j0m83pak1adfjx4nrspj17h88-nixos-test-driver-immichframe/bin/nixos-test-driver -o $out</pre>
