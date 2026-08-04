From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invidious: 2.20260723.0 -> 2.20260804.0
Date: Tue, 04 Aug 2026 23:19:42 +0000
Message-ID: <549332.c5185678095@nixpkgs.nixlore.dev>
In-Reply-To: <549332@nixpkgs.nixlore.dev>
References: <549332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549332#issuecomment-5185678095
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549332`
Commit: `d3029c2f6a00d774c88632112d022cccf9cee033`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- invidious

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- invidious

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- invidious

---

invidious
<pre>       /nix/store/vxv1vd722x1fgikrdn4myr7hpxjdq67l-crystal-1.19.1-lib/crystal/crystal/main.cr:50:5 in &#x27;main&#x27;
       /nix/store/vxv1vd722x1fgikrdn4myr7hpxjdq67l-crystal-1.19.1-lib/crystal/crystal/system/unix/main.cr:9:3 in &#x27;main&#x27;

     # spec/invidious/socks_proxy_spec.cr:199

Finished in 138.86 milliseconds
172 examples, 8 failures (8 errors)
Randomized with seed: 89235

Failed examples:

crystal spec spec/invidious/socks_proxy_spec.cr:227 # SOCKS5::ProxyClient drives a real HTTP::Client request through the SOCKS tunnel via #socks_proxy=
crystal spec spec/invidious/socks_proxy_spec.cr:170 # SOCKS5::ProxyClient encodes an IPv6 literal target as ATYP 0x04 (with :: zero-compression)
crystal spec spec/invidious/socks_proxy_spec.cr:156 # SOCKS5::ProxyClient encodes an IPv4 literal target as ATYP 0x01
crystal spec spec/invidious/socks_proxy_spec.cr:213 # SOCKS5::ProxyClient returns a usable tunnel IO after the handshake
crystal spec spec/invidious/socks_proxy_spec.cr:206 # SOCKS5::ProxyClient raises when the proxy requires auth but no credentials are configured
crystal spec spec/invidious/socks_proxy_spec.cr:141 # SOCKS5::ProxyClient sends a hostname target as a domain-type address (ATYP 0x03) for proxy-side resolution
crystal spec spec/invidious/socks_proxy_spec.cr:185 # SOCKS5::ProxyClient offers username/password auth and authenticates (RFC 1929)
crystal spec spec/invidious/socks_proxy_spec.cr:199 # SOCKS5::ProxyClient raises when the proxy rejects the supplied credentials
</pre>
