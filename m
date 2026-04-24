From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fosrl-newt: mark broken for Darwin; fosrl-{newt,olm}: enable __structuredAttrs
Date: Fri, 24 Apr 2026 02:34:51 +0000
Message-ID: <509882.c4310207368@nixpkgs.nixlore.dev>
In-Reply-To: <509882@nixpkgs.nixlore.dev>
References: <509882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509882#issuecomment-4310207368
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509882`
Commit: `411f65783748c48f88eb39ddc7d3b0d89ca6f106`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- fosrl-newt

  :white_check_mark: 1 package built:

- fosrl-olm

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- fosrl-newt

  :white_check_mark: 1 package built:

- fosrl-olm

---

Error logs: `x86_64-darwin`

fosrl-newt
<pre>    shared_bind_test.go:296: WireGuard Send failed: write udp [::]:53255-&gt;[::]:57119: sendto: no route to host
    shared_bind_test.go:296: WireGuard Send failed: write udp [::]:53255-&gt;[::]:57119: sendto: no route to host
    shared_bind_test.go:309: Hole punch WriteToUDP failed: write udp [::]:53255-&gt;[::]:57119: sendto: no route to host
    shared_bind_test.go:309: Hole punch WriteToUDP failed: write udp [::]:53255-&gt;[::]:57119: sendto: no route to host
    shared_bind_test.go:296: WireGuard Send failed: write udp [::]:53255-&gt;[::]:57119: sendto: no route to host
    shared_bind_test.go:309: Hole punch WriteToUDP failed: write udp [::]:53255-&gt;[::]:57119: sendto: no route to host
    shared_bind_test.go:296: WireGuard Send failed: write udp [::]:53255-&gt;[::]:57119: sendto: no route to host
    shared_bind_test.go:296: WireGuard Send failed: write udp [::]:53255-&gt;[::]:57119: sendto: no route to host
    shared_bind_test.go:309: Hole punch WriteToUDP failed: write udp [::]:53255-&gt;[::]:57119: sendto: no route to host
    shared_bind_test.go:296: WireGuard Send failed: write udp [::]:53255-&gt;[::]:57119: sendto: no route to host
    shared_bind_test.go:309: Hole punch WriteToUDP failed: write udp [::]:53255-&gt;[::]:57119: sendto: no route to host
    shared_bind_test.go:296: WireGuard Send failed: write udp [::]:53255-&gt;[::]:57119: sendto: no route to host
    shared_bind_test.go:309: Hole punch WriteToUDP failed: write udp [::]:53255-&gt;[::]:57119: sendto: no route to host
--- FAIL: TestNetstackRouting (0.00s)
    shared_bind_test.go:472: Send failed: write udp [::]:60724-&gt;[::]:63630: sendto: no route to host
--- FAIL: TestSocketRouting (0.00s)
    shared_bind_test.go:535: Send failed: write udp [::]:63382-&gt;[::]:57068: sendto: no route to host
FAIL
FAIL	github.com/fosrl/newt/bind	0.484s
FAIL</pre>

---

Error logs: `aarch64-darwin`

fosrl-newt
<pre>    shared_bind_test.go:309: Hole punch WriteToUDP failed: write udp [::]:64825-&gt;[::]:49720: sendto: no route to host
    shared_bind_test.go:309: Hole punch WriteToUDP failed: write udp [::]:64825-&gt;[::]:49720: sendto: no route to host
    shared_bind_test.go:296: WireGuard Send failed: write udp [::]:64825-&gt;[::]:49720: sendto: no route to host
    shared_bind_test.go:296: WireGuard Send failed: write udp [::]:64825-&gt;[::]:49720: sendto: no route to host
    shared_bind_test.go:309: Hole punch WriteToUDP failed: write udp [::]:64825-&gt;[::]:49720: sendto: no route to host
    shared_bind_test.go:309: Hole punch WriteToUDP failed: write udp [::]:64825-&gt;[::]:49720: sendto: no route to host
    shared_bind_test.go:296: WireGuard Send failed: write udp [::]:64825-&gt;[::]:49720: sendto: no route to host
    shared_bind_test.go:309: Hole punch WriteToUDP failed: write udp [::]:64825-&gt;[::]:49720: sendto: no route to host
    shared_bind_test.go:296: WireGuard Send failed: write udp [::]:64825-&gt;[::]:49720: sendto: no route to host
    shared_bind_test.go:296: WireGuard Send failed: write udp [::]:64825-&gt;[::]:49720: sendto: no route to host
    shared_bind_test.go:309: Hole punch WriteToUDP failed: write udp [::]:64825-&gt;[::]:49720: sendto: no route to host
    shared_bind_test.go:309: Hole punch WriteToUDP failed: write udp [::]:64825-&gt;[::]:49720: sendto: no route to host
    shared_bind_test.go:296: WireGuard Send failed: write udp [::]:64825-&gt;[::]:49720: sendto: no route to host
--- FAIL: TestNetstackRouting (0.00s)
    shared_bind_test.go:472: Send failed: write udp [::]:63994-&gt;[::]:58194: sendto: no route to host
--- FAIL: TestSocketRouting (0.00s)
    shared_bind_test.go:535: Send failed: write udp [::]:54521-&gt;[::]:53406: sendto: no route to host
FAIL
FAIL	github.com/fosrl/newt/bind	0.271s
FAIL</pre>
