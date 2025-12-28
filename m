From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] age: 1.2.1 -> 1.3.1, modernize
Date: Sun, 28 Dec 2025 01:34:56 +0000
Message-ID: <474666.c3694360000@nixpkgs.nixlore.dev>
In-Reply-To: <474666@nixpkgs.nixlore.dev>
References: <474666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474666#issuecomment-3694360000
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 474666`
Commit: `9b5cc841e269cc73e75cb836a5fb719b47e6622e`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- age
- age-plugin-tpm
- passage

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- age
- age-plugin-tpm
- passage

---
### `x86_64-darwin`

  :white_check_mark: 3 packages built:

- age
- age-plugin-tpm
- passage

---
### `aarch64-darwin`

  :white_check_mark: 3 packages built:

- age
- age-plugin-tpm
- passage

---

Error logs: `aarch64-linux`

age
<pre>Building subPackage ./tag
Building subPackage ./tag/internal/age-plugin-tagtest
Building subPackage ./tag/internal/tagtest
Running phase: checkPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;checkPhase&quot;}
ok  	filippo.io/age	4.652s
ok  	filippo.io/age/agessh	0.315s
ok  	filippo.io/age/armor	0.010s
--- FAIL: TestScript (0.00s)
    --- FAIL: TestScript/scrypt (0.50s)
        testscript.go:584: # encrypt with a provided passphrase (0.070s)
            &gt; stdin input
            &gt; ttyin terminal
            &gt; age -p -o test.age
            &gt; ttyout &#x27;Enter passphrase&#x27;
            FAIL: testdata/scrypt.txt:8: no match for `Enter passphrase` found in ttyout

FAIL
FAIL	filippo.io/age/cmd/age	1.062s
FAIL</pre>
