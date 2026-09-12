From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: add `proto` output to fix `protobufc` build
Date: Sat, 12 Sep 2026 14:08:25 +0000
Message-ID: <562223.c5646382333@nixpkgs.nixlore.dev>
In-Reply-To: <562223@nixpkgs.nixlore.dev>
References: <562223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562223#issuecomment-5646382333
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · 9944c84aed139ce23aa3920382a0e77beaae9ff9 → 31e7b77199bbdd2d5a8fbfad9d8cef585422acfb\*

Expand this for a reproducible command.
```sh
npb --base 9944c84aed139ce23aa3920382a0e77beaae9ff9 --head 31e7b77199bbdd2d5a8fbfad9d8cef585422acfb --patch 5febd0956299577bacfb9995d8a8d6a57bebb5f2...9e8378652d9fbaaa5238a6d782eeb0d78ad57700 -p protobufc -p protobuf_33 -s x86_64-linux -s aarch64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 5 packages
- `protobuf_33.tests.celery`
- `protobuf_33.tests.grpc`
- `protobuf_33.tests.pythonProtobuf`
- `protobuf_33.tests.version`
- `protobuf_33`

❌ → ✅ · 2 packages
- `protobuf_33.tests.pkg-config`
- `protobufc`

### `aarch64-linux`

✅ → ✅ · 5 packages
- `protobuf_33.tests.celery`
- `protobuf_33.tests.grpc`
- `protobuf_33.tests.pythonProtobuf`
- `protobuf_33.tests.version`
- `protobuf_33`

❌ → ✅ · 2 packages
- `protobuf_33.tests.pkg-config`
- `protobufc`
