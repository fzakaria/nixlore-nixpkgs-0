From: "rpqt" <rpqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passless: 0.13.0 -> 0.15.1
Date: Thu, 06 Aug 2026 17:50:02 +0000
Message-ID: <549811.c5207962087@nixpkgs.nixlore.dev>
In-Reply-To: <549811@nixpkgs.nixlore.dev>
References: <549811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549811#issuecomment-5207962087
X-GitHub-Login: rpqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549811`
Commit: `13a8e380ffafa54e76d3fba18185b3ddfb146cf6`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- passless

---

passless
<pre>test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

   Doc-tests passless_rs

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

   Doc-tests passless_uhid

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
checkPhase completed in 1 minutes 12 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing cargoInstallHook
install: target &#x27;/nix/store/48bdq1j5l7cldagfws3nhf44s03286kz-passless-0.15.1/etc/udev/rules.d&#x27;: No such file or directory</pre>
