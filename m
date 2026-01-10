From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nextcloud31.packages.apps.recognize: 9.0.7 -> 9.0.9, 10.0.4 -> 10.0.7
Date: Sat, 10 Jan 2026 20:17:22 +0000
Message-ID: <478798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478798
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Bumped versions and updated hashes

had to go to nodejs 22 to fix the following
```
Classifier process output: TypeError: (0 , util_1.isNullOrUndefined) is not a function
    at createTensorsTypeOpAttr (/nix/store/drralynyfj061f3rxkfk5vchvs5255mr-nextcloud-app-recognize-9.0.9/node_modules/@tensorflow/tfjs-node/dist/nodejs_kernel_backend.js:675:38)
    at Object.kernelFunc (/nix/store/drralynyfj061f3rxkfk5vchvs5255mr-nextcloud-app-recognize-9.0.9/node_modules/@tensorflow/tfjs-node/dist/kernels/Cast.js:30:65)
    at kernelFunc (/nix/store/drralynyfj061f3rxkfk5vchvs5255mr-nextcloud-app-recognize-9.0.9/node_modules/@tensorflow/tfjs/node_modules/@tensorflow/tfjs-core/dist/tf-core.node.js:4707:32)
    at /nix/store/drralynyfj061f3rxkfk5vchvs5255mr-nextcloud-app-recognize-9.0.9/node_modules/@tensorflow/tfjs/node_modules/@tensorflow/tfjs-core/dist/tf-core.node.js:4767:27
    at Engine.scopedRun (/nix/store/drralynyfj061f3rxkfk5vchvs5255mr-nextcloud-app-recognize-9.0.9/node_modules/@tensorflow/tfjs/node_modules/@tensorflow/tfjs-core/dist/tf-core.node.js:4572:23)
    at Engine.runKernelFunc (/nix/store/drralynyfj061f3rxkfk5vchvs5255mr-nextcloud-app-recognize-9.0.9/node_modules/@tensorflow/tfjs/node_modules/@tensorflow/tfjs-core/dist/tf-core.node.js:4763:14)
    at Engine.runKernel (/nix/store/drralynyfj061f3rxkfk5vchvs5255mr-nextcloud-app-recognize-9.0.9/node_modules/@tensorflow/tfjs/node_modules/@tensorflow/tfjs-core/dist/tf-core.node.js:4636:21)
    at cast_ (/nix/store/drralynyfj061f3rxkfk5vchvs5255mr-nextcloud-app-recognize-9.0.9/node_modules/@tensorflow/tfjs/dist/tf.node.js:4084:19)
    at cast__op (/nix/store/drralynyfj061f3rxkfk5vchvs5255mr-nextcloud-app-recognize-9.0.9/node_modules/@tensorflow/tfjs/dist/tf.node.js:4027:28)
    at getGlobalTensorClass.toInt (/nix/store/drralynyfj061f3rxkfk5vchvs5255mr-nextcloud-app-recognize-9.0.9/node_modules/@tensorflow/tfjs/dist/tf.node.js:33989:12)
```
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/478798
base-commit: a0e533108991c29f46bc9a66313689d55b675189
