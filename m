From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.fetchtorrent: verify and delete in postFetch
Date: Tue, 04 Nov 2025 01:07:41 +0000
Message-ID: <458193.c3483270909@nixpkgs.nixlore.dev>
In-Reply-To: <458193@nixpkgs.nixlore.dev>
References: <458193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458193#issuecomment-3483270909
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458193`
Commit: [`b9464c6a20274246fe4290c6dc8565ce4f800f82`](https://github.com/NixOS/nixpkgs/commit/b9464c6a20274246fe4290c6dc8565ce4f800f82) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b9464c6a20274246fe4290c6dc8565ce4f800f82..pull/458193/head))
Merge: [`904c3eb23f22545ed659a76f4b14116085363995`](https://github.com/NixOS/nixpkgs/commit/904c3eb23f22545ed659a76f4b14116085363995)

Logs: https://github.com/ToasterUwU/nixpkgs-review-gha/actions/runs/19053890316

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)
- tests.fetchtorrent.http-link-rqbit (tests.fetchtorrent.http-link-rqbit-flattened)
- tests.fetchtorrent.http-link-rqbit-unflattened

  :white_check_mark: 3 packages built:

- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- tests.fetchtorrent.magnet-link-rqbit (tests.fetchtorrent.magnet-link-rqbit-flattened)
- tests.fetchtorrent.magnet-link-rqbit-unflattened

---

Error logs: `x86_64-linux`

tests.fetchtorrent.http-link
<pre>[2025-11-04 00:50:49.401] web.cc:174: Will verify tracker certs using envvar CURL_CA_BUNDLE: none
[2025-11-04 00:50:49.401] web.cc:176: NB: this only works if you built against libcurl with openssl or gnutls, NOT nss
[2025-11-04 00:50:49.401] web.cc:177: NB: Invalid certs will appear as &#x27;Could not connect to tracker&#x27; like many other errors
[2025-11-04 00:50:49.402] rpc-server.cc:763: Added &#x27;127.0.0.1&#x27; to host whitelist
[2025-11-04 00:50:49.402] rpc-server.cc:763: Added &#x27;::1&#x27; to host whitelist
[2025-11-04 00:50:49.402] rpc-server.cc:923: Serving RPC and Web requests from &#x27;/nix/store/5m5w12g71nmzz6fhf2r3b1dmywa54s15-transmission-4.0.6/share/transmission/public_html&#x27;
[2025-11-04 00:50:49.402] session.cc:646: Transmission version 4.0.6 (0) starting
[2025-11-04 00:50:49.402] session.cc:404: Listening to incoming peer connections on [0.0.0.0]:51983
[2025-11-04 00:50:49.402] session.cc:404: Listening to incoming peer connections on [::]:51983
[2025-11-04 00:50:49.402] port-forwarding.cc:215: State changed from &#x27;Not forwarded&#x27; to &#x27;Starting&#x27;
[2025-11-04 00:50:49.402] tr-udp.cc:168: Bound UDP IPv4 address [0.0.0.0]:51983
[2025-11-04 00:50:49.402] tr-udp.cc:202: Bound UDP IPv6 address [::]:51983
[2025-11-04 00:50:49.403] rpc-server.cc:763: Added &#x27;127.0.0.1&#x27; to host whitelist
[2025-11-04 00:50:49.403] rpc-server.cc:763: Added &#x27;::1&#x27; to host whitelist
[2025-11-04 00:50:49.403] rpc-server.cc:923: Serving RPC and Web requests from &#x27;/nix/store/5m5w12g71nmzz6fhf2r3b1dmywa54s15-transmission-4.0.6/share/transmission/public_html&#x27;
[2025-11-04 00:51:49.868] torrent-metainfo.cc:650: no bencoded data to parse (84)
Failed opening torrent file `https://webtorrent.io/torrents/sintel.torrent&#x27;
[2025-11-04 00:51:50.409] session.cc:1328: Transmission version 4.0.6 (0) shutting down
/nix/store/fwk42bs5s6qxfrdkhfslgd4nnfa20vkg-source-salted-ark5b6alczkf
/nix/store/fwk42bs5s6qxfrdkhfslgd4nnfa20vkg-source-salted-ark5b6alczkf/downloadedDirectory</pre>

tests.fetchtorrent.http-link-rqbit
<pre>2025-11-04T00:50:40.023522Z  INFO rqbit: increased open file limit limit=1048576
2025-11-04T00:50:40.079567Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:60627/: error sending request
2025-11-04T00:50:40.079785Z  INFO librqbit::session: Listening on 0.0.0.0:4242 for incoming peer connections
2025-11-04T00:50:40.079883Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:35133
2025-11-04T00:50:40.079978Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302d92dda54cac6c4879d4a2dc1f
2025-11-04T00:50:40.133587Z  INFO rqbit: starting HTTP API at http://127.0.0.1:60627
2025-11-04T00:51:40.360566Z ERROR rqbit: error adding &quot;https://webtorrent.io/torrents/sintel.torrent&quot;: GET https://webtorrent.io/torrents/sintel.torrent returned 504 Gateway Timeout
2025-11-04T00:51:40.361769Z ERROR rqbit: error running rqbit: no torrents were added</pre>

tests.fetchtorrent.http-link-rqbit-unflattened
<pre>2025-11-04T00:50:39.997237Z  INFO rqbit: increased open file limit limit=1048576
2025-11-04T00:50:40.090094Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:62212/: error sending request
2025-11-04T00:50:40.090223Z  INFO librqbit::session: Listening on 0.0.0.0:4243 for incoming peer connections
2025-11-04T00:50:40.090272Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:36438
2025-11-04T00:50:40.090288Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302db9c426971c16a9467919880c
2025-11-04T00:50:40.139491Z  INFO rqbit: starting HTTP API at http://127.0.0.1:62212
2025-11-04T00:51:40.366621Z ERROR rqbit: error adding &quot;https://webtorrent.io/torrents/sintel.torrent&quot;: GET https://webtorrent.io/torrents/sintel.torrent returned 504 Gateway Timeout
2025-11-04T00:51:40.367673Z ERROR rqbit: error running rqbit: no torrents were added</pre>

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)
- tests.fetchtorrent.http-link-rqbit (tests.fetchtorrent.http-link-rqbit-flattened)
- tests.fetchtorrent.http-link-rqbit-unflattened

  :white_check_mark: 3 packages built:

- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- tests.fetchtorrent.magnet-link-rqbit (tests.fetchtorrent.magnet-link-rqbit-flattened)
- tests.fetchtorrent.magnet-link-rqbit-unflattened

---

Error logs: `aarch64-linux`

tests.fetchtorrent.http-link
<pre>[2025-11-04 00:51:07.149] web.cc:174: Will verify tracker certs using envvar CURL_CA_BUNDLE: none
[2025-11-04 00:51:07.149] web.cc:176: NB: this only works if you built against libcurl with openssl or gnutls, NOT nss
[2025-11-04 00:51:07.149] web.cc:177: NB: Invalid certs will appear as &#x27;Could not connect to tracker&#x27; like many other errors
[2025-11-04 00:51:07.149] rpc-server.cc:763: Added &#x27;127.0.0.1&#x27; to host whitelist
[2025-11-04 00:51:07.149] rpc-server.cc:763: Added &#x27;::1&#x27; to host whitelist
[2025-11-04 00:51:07.149] rpc-server.cc:923: Serving RPC and Web requests from &#x27;/nix/store/mb557an7y2c6mgg9kxn9qg8h2imafg77-transmission-4.0.6/share/transmission/public_html&#x27;
[2025-11-04 00:51:07.150] session.cc:646: Transmission version 4.0.6 (0) starting
[2025-11-04 00:51:07.150] session.cc:404: Listening to incoming peer connections on [0.0.0.0]:56780
[2025-11-04 00:51:07.150] session.cc:404: Listening to incoming peer connections on [::]:56780
[2025-11-04 00:51:07.150] port-forwarding.cc:215: State changed from &#x27;Not forwarded&#x27; to &#x27;Starting&#x27;
[2025-11-04 00:51:07.150] tr-udp.cc:168: Bound UDP IPv4 address [0.0.0.0]:56780
[2025-11-04 00:51:07.150] tr-udp.cc:202: Bound UDP IPv6 address [::]:56780
[2025-11-04 00:51:07.151] rpc-server.cc:763: Added &#x27;127.0.0.1&#x27; to host whitelist
[2025-11-04 00:51:07.151] rpc-server.cc:763: Added &#x27;::1&#x27; to host whitelist
[2025-11-04 00:51:07.151] rpc-server.cc:923: Serving RPC and Web requests from &#x27;/nix/store/mb557an7y2c6mgg9kxn9qg8h2imafg77-transmission-4.0.6/share/transmission/public_html&#x27;
[2025-11-04 00:52:07.716] torrent-metainfo.cc:650: no bencoded data to parse (84)
Failed opening torrent file `https://webtorrent.io/torrents/sintel.torrent&#x27;
[2025-11-04 00:52:08.166] session.cc:1328: Transmission version 4.0.6 (0) shutting down
/nix/store/0yjg18scjl4930srzy3f5ahl5apgr79w-source-salted-1flsfxby3405
/nix/store/0yjg18scjl4930srzy3f5ahl5apgr79w-source-salted-1flsfxby3405/downloadedDirectory</pre>

tests.fetchtorrent.http-link-rqbit
<pre>2025-11-04T00:50:58.907826Z  INFO rqbit: increased open file limit limit=1048576
2025-11-04T00:50:58.947643Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:52765/: error sending request
2025-11-04T00:50:58.947728Z  INFO librqbit::session: Listening on 0.0.0.0:4240 for incoming peer connections
2025-11-04T00:50:58.947773Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:53612
2025-11-04T00:50:58.947783Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302d93a3692c6926f5c63bd92877
2025-11-04T00:50:58.981283Z  INFO rqbit: starting HTTP API at http://127.0.0.1:52765
2025-11-04T00:51:59.249402Z ERROR rqbit: error adding &quot;https://webtorrent.io/torrents/sintel.torrent&quot;: GET https://webtorrent.io/torrents/sintel.torrent returned 504 Gateway Timeout
2025-11-04T00:51:59.250162Z ERROR rqbit: error running rqbit: no torrents were added</pre>

tests.fetchtorrent.http-link-rqbit-unflattened
<pre>2025-11-04T00:50:58.945970Z  INFO rqbit: increased open file limit limit=1048576
2025-11-04T00:50:58.989900Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:62895/: error sending request
2025-11-04T00:50:58.990053Z  INFO librqbit::session: Listening on 0.0.0.0:4241 for incoming peer connections
2025-11-04T00:50:58.991128Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:48547
2025-11-04T00:50:58.991314Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302d1802ea1c0fb7746dfa8338bd
2025-11-04T00:50:59.037512Z  INFO rqbit: starting HTTP API at http://127.0.0.1:62895
2025-11-04T00:51:59.263583Z ERROR rqbit: error adding &quot;https://webtorrent.io/torrents/sintel.torrent&quot;: GET https://webtorrent.io/torrents/sintel.torrent returned 504 Gateway Timeout
2025-11-04T00:51:59.264308Z ERROR rqbit: error running rqbit: no torrents were added</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)
- tests.fetchtorrent.http-link-rqbit (tests.fetchtorrent.http-link-rqbit-flattened)
- tests.fetchtorrent.http-link-rqbit-unflattened

  :white_check_mark: 3 packages built:

- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- tests.fetchtorrent.magnet-link-rqbit (tests.fetchtorrent.magnet-link-rqbit-flattened)
- tests.fetchtorrent.magnet-link-rqbit-unflattened

---

Error logs: `x86_64-darwin`

tests.fetchtorrent.http-link
<pre>[2025-11-04 01:06:06.045] web.cc:175: Will verify tracker certs using envvar CURL_CA_BUNDLE: none
[2025-11-04 01:06:06.046] web.cc:176: NB: this only works if you built against libcurl with openssl or gnutls, NOT nss
[2025-11-04 01:06:06.046] web.cc:177: NB: Invalid certs will appear as &#x27;Could not connect to tracker&#x27; like many other errors
[2025-11-04 01:06:06.047] rpc-server.cc:763: Added &#x27;127.0.0.1&#x27; to host whitelist
[2025-11-04 01:06:06.047] rpc-server.cc:763: Added &#x27;::1&#x27; to host whitelist
[2025-11-04 01:06:06.047] rpc-server.cc:923: Serving RPC and Web requests from &#x27;/nix/store/5xib89z73xc05iqh290ksg7qcf2bjhgf-transmission-4.0.6/share/transmission/public_html&#x27;
[2025-11-04 01:06:06.047] session.cc:646: Transmission version 4.0.6 (0) starting
[2025-11-04 01:06:06.048] session.cc:405: Listening to incoming peer connections on [0.0.0.0]:62296
[2025-11-04 01:06:06.048] session.cc:405: Listening to incoming peer connections on [::]:62296
[2025-11-04 01:06:06.049] port-forwarding.cc:218: State changed from &#x27;Not forwarded&#x27; to &#x27;Starting&#x27;
[2025-11-04 01:06:06.049] tr-udp.cc:168: Bound UDP IPv4 address [0.0.0.0]:62296
[2025-11-04 01:06:06.050] tr-udp.cc:202: Bound UDP IPv6 address [::]:62296
[2025-11-04 01:06:06.058] rpc-server.cc:763: Added &#x27;127.0.0.1&#x27; to host whitelist
[2025-11-04 01:06:06.058] rpc-server.cc:763: Added &#x27;::1&#x27; to host whitelist
[2025-11-04 01:06:06.058] rpc-server.cc:923: Serving RPC and Web requests from &#x27;/nix/store/5xib89z73xc05iqh290ksg7qcf2bjhgf-transmission-4.0.6/share/transmission/public_html&#x27;
[2025-11-04 01:07:06.804] torrent-metainfo.cc:650: no bencoded data to parse (92)
Failed opening torrent file `https://webtorrent.io/torrents/sintel.torrent&#x27;
[2025-11-04 01:07:07.610] session.cc:1328: Transmission version 4.0.6 (0) shutting down
/nix/store/sghmkpiif9dv3mcqaswyb2gwihx0l8k1-source-salted-h418di9w75cd
/nix/store/sghmkpiif9dv3mcqaswyb2gwihx0l8k1-source-salted-h418di9w75cd/downloadedDirectory</pre>

tests.fetchtorrent.http-link-rqbit
<pre>2025-11-04T01:05:53.891542Z  INFO rqbit: increased open file limit limit=1048576
2025-11-04T01:05:53.897713Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:53386/: error sending request
2025-11-04T01:05:53.898168Z  INFO librqbit::session: Listening on 0.0.0.0:4242 for incoming peer connections
2025-11-04T01:05:53.898303Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:64846
2025-11-04T01:05:53.898324Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302db8530e15fe9be02a21cb84ff
2025-11-04T01:05:53.899111Z  INFO rqbit: starting HTTP API at http://127.0.0.1:53386
2025-11-04T01:05:54.099003Z ERROR rqbit: error adding &quot;https://webtorrent.io/torrents/sintel.torrent&quot;: error downloading torrent metadata

Caused by:
    0: error sending request
    1: client error (Connect)
    2: bad certificate format
2025-11-04T01:05:54.100166Z ERROR rqbit: error running rqbit: no torrents were added</pre>

tests.fetchtorrent.http-link-rqbit-unflattened
<pre>2025-11-04T01:06:15.128002Z  INFO rqbit: increased open file limit limit=1048576
2025-11-04T01:06:15.130749Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:61247/: error sending request
2025-11-04T01:06:15.131124Z  INFO librqbit::session: Listening on 0.0.0.0:4240 for incoming peer connections
2025-11-04T01:06:15.131277Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:62201
2025-11-04T01:06:15.131301Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302d9311a71787f20ceb92bc9922
2025-11-04T01:06:15.131903Z  INFO rqbit: starting HTTP API at http://127.0.0.1:61247
2025-11-04T01:06:15.161190Z ERROR rqbit: error adding &quot;https://webtorrent.io/torrents/sintel.torrent&quot;: error downloading torrent metadata

Caused by:
    0: error sending request
    1: client error (Connect)
    2: bad certificate format
2025-11-04T01:06:15.162226Z ERROR rqbit: error running rqbit: no torrents were added</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)
- tests.fetchtorrent.http-link-rqbit (tests.fetchtorrent.http-link-rqbit-flattened)
- tests.fetchtorrent.http-link-rqbit-unflattened

  :white_check_mark: 3 packages built:

- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- tests.fetchtorrent.magnet-link-rqbit (tests.fetchtorrent.magnet-link-rqbit-flattened)
- tests.fetchtorrent.magnet-link-rqbit-unflattened

---

Error logs: `aarch64-darwin`

tests.fetchtorrent.http-link
<pre>[2025-11-04 00:49:54.174] web.cc:175: Will verify tracker certs using envvar CURL_CA_BUNDLE: none
[2025-11-04 00:49:54.174] web.cc:176: NB: this only works if you built against libcurl with openssl or gnutls, NOT nss
[2025-11-04 00:49:54.174] web.cc:177: NB: Invalid certs will appear as &#x27;Could not connect to tracker&#x27; like many other errors
[2025-11-04 00:49:54.174] rpc-server.cc:763: Added &#x27;127.0.0.1&#x27; to host whitelist
[2025-11-04 00:49:54.174] rpc-server.cc:763: Added &#x27;::1&#x27; to host whitelist
[2025-11-04 00:49:54.174] rpc-server.cc:923: Serving RPC and Web requests from &#x27;/nix/store/sxbm8z05yhgrr39gf038f91wf4n422mr-transmission-4.0.6/share/transmission/public_html&#x27;
[2025-11-04 00:49:54.174] session.cc:646: Transmission version 4.0.6 (0) starting
[2025-11-04 00:49:54.174] session.cc:405: Listening to incoming peer connections on [0.0.0.0]:52640
[2025-11-04 00:49:54.175] session.cc:405: Listening to incoming peer connections on [::]:52640
[2025-11-04 00:49:54.175] port-forwarding.cc:218: State changed from &#x27;Not forwarded&#x27; to &#x27;Starting&#x27;
[2025-11-04 00:49:54.175] tr-udp.cc:168: Bound UDP IPv4 address [0.0.0.0]:52640
[2025-11-04 00:49:54.175] tr-udp.cc:202: Bound UDP IPv6 address [::]:52640
[2025-11-04 00:49:54.176] rpc-server.cc:763: Added &#x27;127.0.0.1&#x27; to host whitelist
[2025-11-04 00:49:54.176] rpc-server.cc:763: Added &#x27;::1&#x27; to host whitelist
[2025-11-04 00:49:54.176] rpc-server.cc:923: Serving RPC and Web requests from &#x27;/nix/store/sxbm8z05yhgrr39gf038f91wf4n422mr-transmission-4.0.6/share/transmission/public_html&#x27;
[2025-11-04 00:50:54.792] torrent-metainfo.cc:650: no bencoded data to parse (92)
Failed opening torrent file `https://webtorrent.io/torrents/sintel.torrent&#x27;
[2025-11-04 00:50:55.723] session.cc:1328: Transmission version 4.0.6 (0) shutting down
/nix/store/6dq0by2bwf32lphck4v2hg5jzziqfwg9-source-salted-ml8nb4szjn4k
/nix/store/6dq0by2bwf32lphck4v2hg5jzziqfwg9-source-salted-ml8nb4szjn4k/downloadedDirectory</pre>

tests.fetchtorrent.http-link-rqbit
<pre>2025-11-04T00:49:51.511709Z  INFO rqbit: increased open file limit limit=1048576
2025-11-04T00:49:51.512007Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:60619/: error sending request
2025-11-04T00:49:51.512114Z  INFO librqbit::session: Listening on 0.0.0.0:4241 for incoming peer connections
2025-11-04T00:49:51.512138Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:53776
2025-11-04T00:49:51.512142Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302d0f13cfef8c59cdc1f3501a7a
2025-11-04T00:49:51.512218Z  INFO rqbit: starting HTTP API at http://127.0.0.1:60619
2025-11-04T00:49:51.613803Z ERROR rqbit: error adding &quot;https://webtorrent.io/torrents/sintel.torrent&quot;: error downloading torrent metadata

Caused by:
    0: error sending request
    1: client error (Connect)
    2: bad certificate format
2025-11-04T00:49:51.676441Z ERROR rqbit: error running rqbit: no torrents were added</pre>

tests.fetchtorrent.http-link-rqbit-unflattened
<pre>2025-11-04T00:49:51.268709Z  INFO rqbit: increased open file limit limit=1048576
2025-11-04T00:49:51.268923Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:60001/: error sending request
2025-11-04T00:49:51.269000Z  INFO librqbit::session: Listening on 0.0.0.0:4241 for incoming peer connections
2025-11-04T00:49:51.269033Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:59824
2025-11-04T00:49:51.269037Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302dbd97a59af9d89320316da135
2025-11-04T00:49:51.269143Z  INFO rqbit: starting HTTP API at http://127.0.0.1:60001
2025-11-04T00:49:51.386831Z ERROR rqbit: error adding &quot;https://webtorrent.io/torrents/sintel.torrent&quot;: error downloading torrent metadata

Caused by:
    0: error sending request
    1: client error (Connect)
    2: bad certificate format
2025-11-04T00:49:51.442761Z ERROR rqbit: error running rqbit: no torrents were added</pre>
