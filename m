From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoofdpi: 0.12.0 -> 1.1.3
Date: Thu, 11 Dec 2025 15:51:21 +0000
Message-ID: <464748.r3568125725@nixpkgs.nixlore.dev>
In-Reply-To: <464748@nixpkgs.nixlore.dev>
References: <464748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464748#pullrequestreview-3568125725
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#464748](https://github.com/NixOS/nixpkgs/pull/464748)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464748`
Commit: [`2709a04519f40a8a7d6a02aa1434b78adf70b3d4`](https://github.com/NixOS/nixpkgs/commit/2709a04519f40a8a7d6a02aa1434b78adf70b3d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2709a04519f40a8a7d6a02aa1434b78adf70b3d4..pull/464748/head))
Merge: [`afe2b4ca84d17e8a9b3c83fc5d298a0d551611f2`](https://github.com/NixOS/nixpkgs/commit/afe2b4ca84d17e8a9b3c83fc5d298a0d551611f2)

Logs: https://github.com/s0me1newithhand7s/nixpkgs-review-gha/actions/runs/20138043840

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- spoofdpi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- spoofdpi

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- spoofdpi

---

Error logs: `x86_64-darwin`

spoofdpi
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/p5n8sh9j0xqp7pz0zyynxsfh9dhh4xxm-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd/spoofdpi
# github.com/google/gopacket/pcap
vendor/github.com/google/gopacket/pcap/pcap_unix.go:34:10: fatal error: &#x27;pcap.h&#x27; file not found
   34 | #include &lt;pcap.h&gt;
      |          ^~~~~~~~
1 error generated.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- spoofdpi

---

Error logs: `aarch64-darwin`

spoofdpi
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/p5n8sh9j0xqp7pz0zyynxsfh9dhh4xxm-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd/spoofdpi
# github.com/google/gopacket/pcap
vendor/github.com/google/gopacket/pcap/pcap_unix.go:34:10: fatal error: &#x27;pcap.h&#x27; file not found
   34 | #include &lt;pcap.h&gt;
      |          ^~~~~~~~
1 error generated.</pre>
