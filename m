From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: modernize, add self as maintainer
Date: Tue, 04 Nov 2025 15:35:24 +0000
Message-ID: <458321.c3486619953@nixpkgs.nixlore.dev>
In-Reply-To: <458321@nixpkgs.nixlore.dev>
References: <458321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458321#issuecomment-3486619953
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458321`
Commit: [`a12945e62686d8917787f8932e4cb2f31aba015b`](https://github.com/NixOS/nixpkgs/commit/a12945e62686d8917787f8932e4cb2f31aba015b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a12945e62686d8917787f8932e4cb2f31aba015b..pull/458321/head))
Merge: [`4802eb33275d59cddd6a8a49385c1acf5315af46`](https://github.com/NixOS/nixpkgs/commit/4802eb33275d59cddd6a8a49385c1acf5315af46)

Logs: https://github.com/adamperkowski/nixpkgs-review-gha/actions/runs/19073897697

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- vpp

  :x: 1 package failed to build:

- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)

  :white_check_mark: 5 packages built:

- orcania
- subunit
- terminus_font
- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- yder

---

Error logs: `x86_64-linux`

tests.fetchtorrent.http-link
<pre>[2025-11-04 15:33:53.973] web.cc:174: Will verify tracker certs using envvar CURL_CA_BUNDLE: none
[2025-11-04 15:33:53.973] web.cc:176: NB: this only works if you built against libcurl with openssl or gnutls, NOT nss
[2025-11-04 15:33:53.973] web.cc:177: NB: Invalid certs will appear as &#x27;Could not connect to tracker&#x27; like many other errors
[2025-11-04 15:33:53.973] rpc-server.cc:763: Added &#x27;127.0.0.1&#x27; to host whitelist
[2025-11-04 15:33:53.973] rpc-server.cc:763: Added &#x27;::1&#x27; to host whitelist
[2025-11-04 15:33:53.973] rpc-server.cc:923: Serving RPC and Web requests from &#x27;/nix/store/5m5w12g71nmzz6fhf2r3b1dmywa54s15-transmission-4.0.6/share/transmission/public_html&#x27;
[2025-11-04 15:33:53.973] session.cc:646: Transmission version 4.0.6 (0) starting
[2025-11-04 15:33:53.973] session.cc:404: Listening to incoming peer connections on [0.0.0.0]:53008
[2025-11-04 15:33:53.974] session.cc:404: Listening to incoming peer connections on [::]:53008
[2025-11-04 15:33:53.974] port-forwarding.cc:215: State changed from &#x27;Not forwarded&#x27; to &#x27;Starting&#x27;
[2025-11-04 15:33:53.974] tr-udp.cc:168: Bound UDP IPv4 address [0.0.0.0]:53008
[2025-11-04 15:33:53.974] tr-udp.cc:202: Bound UDP IPv6 address [::]:53008
[2025-11-04 15:33:54.080] rpc-server.cc:763: Added &#x27;127.0.0.1&#x27; to host whitelist
[2025-11-04 15:33:54.080] rpc-server.cc:763: Added &#x27;::1&#x27; to host whitelist
[2025-11-04 15:33:54.080] rpc-server.cc:923: Serving RPC and Web requests from &#x27;/nix/store/5m5w12g71nmzz6fhf2r3b1dmywa54s15-transmission-4.0.6/share/transmission/public_html&#x27;
[2025-11-04 15:34:54.639] torrent-metainfo.cc:650: no bencoded data to parse (84)
Failed opening torrent file `https://webtorrent.io/torrents/sintel.torrent&#x27;
[2025-11-04 15:34:55.101] session.cc:1328: Transmission version 4.0.6 (0) shutting down
/nix/store/1ib12vkr6m7dnljc7wzcny39c4nspzlp-source-salted-1i4c2q76w7mk
/nix/store/1ib12vkr6m7dnljc7wzcny39c4nspzlp-source-salted-1i4c2q76w7mk/downloadedDirectory</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)

  :white_check_mark: 5 packages built:

- orcania
- subunit
- terminus_font
- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- yder

---

Error logs: `aarch64-linux`

tests.fetchtorrent.http-link
<pre>[2025-11-04 15:33:15.954] web.cc:174: Will verify tracker certs using envvar CURL_CA_BUNDLE: none
[2025-11-04 15:33:15.954] web.cc:176: NB: this only works if you built against libcurl with openssl or gnutls, NOT nss
[2025-11-04 15:33:15.954] web.cc:177: NB: Invalid certs will appear as &#x27;Could not connect to tracker&#x27; like many other errors
[2025-11-04 15:33:15.954] rpc-server.cc:763: Added &#x27;127.0.0.1&#x27; to host whitelist
[2025-11-04 15:33:15.954] rpc-server.cc:763: Added &#x27;::1&#x27; to host whitelist
[2025-11-04 15:33:15.954] rpc-server.cc:923: Serving RPC and Web requests from &#x27;/nix/store/mb557an7y2c6mgg9kxn9qg8h2imafg77-transmission-4.0.6/share/transmission/public_html&#x27;
[2025-11-04 15:33:15.954] session.cc:646: Transmission version 4.0.6 (0) starting
[2025-11-04 15:33:15.954] session.cc:404: Listening to incoming peer connections on [0.0.0.0]:65517
[2025-11-04 15:33:15.954] session.cc:404: Listening to incoming peer connections on [::]:65517
[2025-11-04 15:33:15.954] port-forwarding.cc:215: State changed from &#x27;Not forwarded&#x27; to &#x27;Starting&#x27;
[2025-11-04 15:33:15.954] tr-udp.cc:168: Bound UDP IPv4 address [0.0.0.0]:65517
[2025-11-04 15:33:15.954] tr-udp.cc:202: Bound UDP IPv6 address [::]:65517
[2025-11-04 15:33:15.994] rpc-server.cc:763: Added &#x27;127.0.0.1&#x27; to host whitelist
[2025-11-04 15:33:15.994] rpc-server.cc:763: Added &#x27;::1&#x27; to host whitelist
[2025-11-04 15:33:15.994] rpc-server.cc:923: Serving RPC and Web requests from &#x27;/nix/store/mb557an7y2c6mgg9kxn9qg8h2imafg77-transmission-4.0.6/share/transmission/public_html&#x27;
[2025-11-04 15:34:16.436] torrent-metainfo.cc:650: no bencoded data to parse (84)
Failed opening torrent file `https://webtorrent.io/torrents/sintel.torrent&#x27;
[2025-11-04 15:34:17.002] session.cc:1328: Transmission version 4.0.6 (0) shutting down
/nix/store/ifl5cd1a1bw64xhq6mj4k25z044ngyj6-source-salted-xrcqzg7fzvyd
/nix/store/ifl5cd1a1bw64xhq6mj4k25z044ngyj6-source-salted-xrcqzg7fzvyd/downloadedDirectory</pre>
