From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvc5: move override into package.nix, modernize
Date: Sat, 31 Jan 2026 22:44:59 +0000
Message-ID: <485691.c3829499534@nixpkgs.nixlore.dev>
In-Reply-To: <485691@nixpkgs.nixlore.dev>
References: <485691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485691#issuecomment-3829499534
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485691`
Commit: [`0ee834e65514d0e171b65e343defb969efad79ae`](https://github.com/NixOS/nixpkgs/commit/0ee834e65514d0e171b65e343defb969efad79ae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ee834e65514d0e171b65e343defb969efad79ae..pull/485691/head))
Merge: [`4376c8a1c059573995e8f2e6c92502e614cf76d6`](https://github.com/NixOS/nixpkgs/commit/4376c8a1c059573995e8f2e6c92502e614cf76d6)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/21549397158

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- cvc5
- isabelle
- isabelle-components.isabelle-linter
- key
- tlaps

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- cvc5
- isabelle
- isabelle-components.isabelle-linter
- key
- tlaps

---
### `x86_64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- tlaps

  :white_check_mark: 4 packages built:

- cvc5
- isabelle
- isabelle-components.isabelle-linter
- key

---

Error logs: `x86_64-darwin`

tlaps
<pre>  cp zenon.bin zenon; \
        else \
  cp zenon.byt zenon; \
fi
: -q zenon.v
: -q zenon_coqbool.v
: -q zenon_equiv.v
: -q zenon_induct.v
: -q zenon_focal.v
mkdir -p &quot;/nix/store/w95jbas4q7lz12j3z7a4y3949k4hnn36-tlaps-1.4.5/bin&quot;
cp zenon &quot;/nix/store/w95jbas4q7lz12j3z7a4y3949k4hnn36-tlaps-1.4.5/bin/&quot;
mkdir -p &quot;/nix/store/w95jbas4q7lz12j3z7a4y3949k4hnn36-tlaps-1.4.5/lib&quot;
cp zenon.v zenon_coqbool.v zenon_equiv.v zenon_induct.v zenon_focal.v &quot;/nix/store/w95jbas4q7lz12j3z7a4y3949k4hnn36-tlaps-1.4.5/lib/&quot;
for i in zenon.vo zenon_coqbool.vo zenon_equiv.vo zenon_induct.vo zenon_focal.vo; \
  do [ ! -f $i ] || cp $i &quot;/nix/store/w95jbas4q7lz12j3z7a4y3949k4hnn36-tlaps-1.4.5/lib/&quot;; \
done
/nix/build/nix-14835-4239561832/tlaps-1.4.5
/nix/build/nix-14835-4239561832/tlaps-1.4.5/isabelle /nix/build/nix-14835-4239561832/tlaps-1.4.5
*** I/O error: /tmp/isabelle-/bash_timing14592739318769060706
*** The error(s) above occurred in session &quot;Pure&quot; (line 3 of &quot;/nix/store/kybsi3jcab1mcd94nrzcfxrmxa5jqm7d-isabelle-2025-2/Isabelle2025-2/src/Pure/ROOT&quot;)</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 2 packages failed to build:

- key
- tlaps

  :white_check_mark: 3 packages built:

- cvc5
- isabelle
- isabelle-components.isabelle-linter

---

Error logs: `aarch64-darwin`

tlaps
<pre>  cp zenon.bin zenon; \
        else \
  cp zenon.byt zenon; \
fi
: -q zenon.v
: -q zenon_coqbool.v
: -q zenon_equiv.v
: -q zenon_induct.v
: -q zenon_focal.v
mkdir -p &quot;/nix/store/cznnx1cvjvbj3ccwij8l1h40vrv2bn6b-tlaps-1.4.5/bin&quot;
cp zenon &quot;/nix/store/cznnx1cvjvbj3ccwij8l1h40vrv2bn6b-tlaps-1.4.5/bin/&quot;
mkdir -p &quot;/nix/store/cznnx1cvjvbj3ccwij8l1h40vrv2bn6b-tlaps-1.4.5/lib&quot;
cp zenon.v zenon_coqbool.v zenon_equiv.v zenon_induct.v zenon_focal.v &quot;/nix/store/cznnx1cvjvbj3ccwij8l1h40vrv2bn6b-tlaps-1.4.5/lib/&quot;
for i in zenon.vo zenon_coqbool.vo zenon_equiv.vo zenon_induct.vo zenon_focal.vo; \
  do [ ! -f $i ] || cp $i &quot;/nix/store/cznnx1cvjvbj3ccwij8l1h40vrv2bn6b-tlaps-1.4.5/lib/&quot;; \
done
/nix/build/nix-4586-1711704025/tlaps-1.4.5
/nix/build/nix-4586-1711704025/tlaps-1.4.5/isabelle /nix/build/nix-4586-1711704025/tlaps-1.4.5
*** I/O error: /tmp/isabelle-/bash_timing5712103515772202431
*** The error(s) above occurred in session &quot;Pure&quot; (line 3 of &quot;/nix/store/wmrgm1sywmb86qycynhmjhkzvy7wnpgs-isabelle-2025-2/Isabelle2025-2/src/Pure/ROOT&quot;)</pre>
