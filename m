From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 9router: init at 0.5.75
Date: Wed, 06 May 2026 20:04:47 +0000
Message-ID: <516830.c4391657638@nixpkgs.nixlore.dev>
In-Reply-To: <516830@nixpkgs.nixlore.dev>
References: <516830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516830#issuecomment-4391657638
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm nope still fails (fails differently though). I tried with both {aarch64,x86_64}-linux and got the same result.
I don't have a darwin machine.

Sorry I don't know a lot about the npm ecosystem so I can't really help here :/


```
       > structuredAttrs is enabled
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/x96454flqbljm5pa5avi8cdpa9x3aggr-source
       > source root is source
       > Running phase: patchPhase
       > Executing npmConfigHook
       > Configuring npm
       > Validating consistency between /build/source/package-lock.json and /nix/store/czsbfq6razjjv5id5if1lvp18shh6kiz-9router-0.4.18-npm-deps/package-lock.json
       >
       > thread 'main' (65) panicked at src/main.rs:326:58:
       > called `Option::unwrap()` on a `None` value
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
