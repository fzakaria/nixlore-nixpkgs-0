From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-greeter: make package more configurable
Date: Thu, 17 Sep 2026 19:33:33 +0000
Message-ID: <564017.c5720090100@nixpkgs.nixlore.dev>
In-Reply-To: <564017@nixpkgs.nixlore.dev>
References: <564017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564017#issuecomment-5720090100
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564017`
Commit: `1fa1cb67cbae0bd84a64e3c5563e34dc0bcdc7dd`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- cosmic-greeter

---

cosmic-greeter
<pre>
running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

   Doc-tests cosmic_greeter

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install flags: --set prefix /nix/store/ls7j1jsd4mj9hiw2g1idgpiz1rls64pi-cosmic-greeter-1.8.0 --set cargo-target-dir target/x86_64-unknown-linux-gnu install
install -Dm0755 target/x86_64-unknown-linux-gnu/release/cosmic-greeter /nix/store/ls7j1jsd4mj9hiw2g1idgpiz1rls64pi-cosmic-greeter-1.8.0/bin/cosmic-greeter
install -Dm0755 cosmic-greeter-start.sh /nix/store/ls7j1jsd4mj9hiw2g1idgpiz1rls64pi-cosmic-greeter-1.8.0/bin/cosmic-greeter-start
install -Dm0755 target/x86_64-unknown-linux-gnu/release/cosmic-greeter-daemon /nix/store/ls7j1jsd4mj9hiw2g1idgpiz1rls64pi-cosmic-greeter-1.8.0/bin/cosmic-greeter-daemon
install: cannot stat &#x27;target/x86_64-unknown-linux-gnu/release/cosmic-greeter-daemon&#x27;: No such file or directory
error: recipe `install-debian` failed on line 75 with exit code 1</pre>
