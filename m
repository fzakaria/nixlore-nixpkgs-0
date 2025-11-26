From: "themg95" <themg95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: Build fails on aarch64-linux
Date: Wed, 26 Nov 2025 05:02:31 +0000
Message-ID: <465029.c3579142486@nixpkgs.nixlore.dev>
In-Reply-To: <465029@nixpkgs.nixlore.dev>
References: <465029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465029#issuecomment-3579142486
X-GitHub-Login: themg95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please give me

```json
{
  "/nix/store/1xnjhiqfksl9lm6n3kljq6w867nb90f1-firefox-0.drv": {
    "args": [
      "-e",
      "/nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh",
      "/nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh"
    ],
    "builder": "/nix/store/kkah9dhf55harqvqpqpk61ggzac5b8mg-bash-5.3p3/bin/bash",
    "env": {
      "__structuredAttrs": "",
      "buildInputs": "/nix/store/0vkqirb963hm21wh13y3zd23dmlbfk61-nodejs-22.20.0-dev",
      "buildPhase": "npm run build -- --out=$out",
      "builder": "/nix/store/kkah9dhf55harqvqpqpk61ggzac5b8mg-bash-5.3p3/bin/bash",
      "cmakeFlags": "",
      "configureFlags": "",
      "depsBuildBuild": "",
      "depsBuildBuildPropagated": "",
      "depsBuildTarget": "",
      "depsBuildTargetPropagated": "",
      "depsHostHost": "",
      "depsHostHostPropagated": "",
      "depsTargetTarget": "",
      "depsTargetTargetPropagated": "",
      "doCheck": "",
      "doInstallCheck": "",
      "dontNpmInstall": "1",
      "dontStrip": "1",
      "mesonFlags": "",
      "name": "firefox-0",
      "nativeBuildInputs": "/nix/store/0vkqirb963hm21wh13y3zd23dmlbfk61-nodejs-22.20.0-dev /nix/store/9xin84hlqqcjj7q26rkj85l237hb7d7v-npm-config-hook /nix/store/9s1gnbd50d0b3xxnrsm5nid5xl0afaym-npm-build-hook /nix/store/jaccc4pj30h969v6mzwwrgixpsl5x3zm-npm-install-hook /nix/store/m0b67b3lmjcxa8aplpl75qpb26gr5vsf-python3-3.13.8",
      "npmBuildScript": "build",
      "npmConfigHook": "/nix/store/9xin84hlqqcjj7q26rkj85l237hb7d7v-npm-config-hook",
      "npmDeps": "/nix/store/kl72ima4rcy9pdyk0j3d66j3n1w4vkj3-firefox-0.0.0-sources",
      "out": "/nix/store/45wqnb7aswdjhnfg8qx3a1a8rhk3k2ln-firefox-0",
      "outputs": "out",
      "patches": "",
      "pname": "firefox",
      "propagatedBuildInputs": "",
      "propagatedNativeBuildInputs": "",
      "src": "/nix/store/gw0g429kz361lz92j3dbslsvkwipxz94-source/extensions/firefox",
      "stdenv": "/nix/store/rcsp4mykd4d0cnxdcjh2qcn865ad793l-stdenv-linux",
      "strictDeps": "1",
      "system": "aarch64-linux",
      "version": "0"
    },
    "inputDrvs": {
      "/nix/store/0v811s9v9dvlhffbzjq3ijv97rg3gphx-bash-5.3p3.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/4sjw3f3s8nf705jpcvvsh3ibpicqj8cb-python3-3.13.8.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/agjd47dcd1474131xifkqzvfw8j4fa2x-npm-install-hook.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/anhi8dig6y3n7iw5cf5nixsdr9z7xiar-npm-config-hook.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/jah3x7rvz45pzy1z6qxvfq37pvx0j8lc-nodejs-22.20.0.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "dev"
        ]
      },
      "/nix/store/rmwk2mlfp678q5vqjkfrv4h6bcsl0h8d-npm-build-hook.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/vym2zndcisrpkqd3fcksgnlc8lpgmcn7-firefox-0.0.0-sources.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/w3qz1sjir898wg4vsrz0w566k9db2hxf-stdenv-linux.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      }
    },
    "inputSrcs": [
      "/nix/store/gw0g429kz361lz92j3dbslsvkwipxz94-source",
      "/nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh",
      "/nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh"
    ],
    "name": "firefox-0",
    "outputs": {
      "out": {
        "path": "/nix/store/45wqnb7aswdjhnfg8qx3a1a8rhk3k2ln-firefox-0"
      }
    },
    "system": "aarch64-linux"
  }
}
```
