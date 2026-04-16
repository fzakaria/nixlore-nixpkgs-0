From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] defuddle: 0.6.4 -> 0.17.0; rename from defuddle-cli
Date: Thu, 16 Apr 2026 20:43:34 +0000
Message-ID: <499369.c4263284923@nixpkgs.nixlore.dev>
In-Reply-To: <499369@nixpkgs.nixlore.dev>
References: <499369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499369#issuecomment-4263284923
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wtf, if I enable `__structuredAttrs` then I get

```
error: builder for '/nix/store/5ddl71has8zfapsaah8g6fmmsxglfcdk-defuddle-0.17.0.drv' failed with exit code 101;
       last 12 log lines:
       > structuredAttrs is enabled
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/r75hsq9ij0vb82hk3f0rz3g2p8jrr7yf-source
       > source root is source
       > Running phase: patchPhase
       > Executing npmConfigHook
       > Configuring npm
       > Validating consistency between /build/source/package-lock.json and /nix/store/lszk4yv8r7mcgvx724khpd02f5ngsp1q-defuddle-0.17.0-npm-deps/package-lock.json
       >
       > thread 'main' (25) panicked at src/main.rs:326:58:
       > called `Option::unwrap()` on a `None` value
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       For full logs, run:
              nix log /nix/store/5ddl71has8zfapsaah8g6fmmsxglfcdk-defuddle-0.17.0.drv
```

edit: #487974
