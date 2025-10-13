From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchpatch: support `hunks` option
Date: Mon, 13 Oct 2025 15:20:18 +0000
Message-ID: <450207.c3397965105@nixpkgs.nixlore.dev>
In-Reply-To: <450207@nixpkgs.nixlore.dev>
References: <450207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450207#issuecomment-3397965105
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 450207 --additional-package tests.fetchpatch --additional-package tests.fetchpatch2`
Commit: `b6659f5d61f337ec2f7471a40baae7398a3c02b1`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- tests.fetchtorrent.http-link (tests.fetchtorrent.http-link-transmission)
- tests.fetchtorrent.http-link-rqbit (tests.fetchtorrent.http-link-rqbit-flattened)
- tests.fetchtorrent.http-link-rqbit-unflattened

  :white_check_mark: 49 packages built:

- nixpkgs-manual
- tests.fetchDebianPatch.libPackage
- tests.fetchDebianPatch.simple
- tests.fetchFirefoxAddon.simple (tests.fetchFirefoxAddon.overridden-source)
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchPypiLegacy.fetchSimple
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.prefetch-git-no-add-path
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-simple
- tests.fetchgit.withGitConfig
- tests.fetchpatch.decode
- tests.fetchpatch.fileWithApostrophe
- tests.fetchpatch.fileWithSpace
- tests.fetchpatch.full
- tests.fetchpatch.hunks
- tests.fetchpatch.relative
- tests.fetchpatch.simple
- tests.fetchpatch2.decode
- tests.fetchpatch2.fileWithApostrophe
- tests.fetchpatch2.fileWithSpace
- tests.fetchpatch2.full
- tests.fetchpatch2.hunks
- tests.fetchpatch2.relative
- tests.fetchpatch2.simple
- tests.fetchtorrent.magnet-link (tests.fetchtorrent.magnet-link-transmission)
- tests.fetchtorrent.magnet-link-rqbit (tests.fetchtorrent.magnet-link-rqbit-flattened)
- tests.fetchtorrent.magnet-link-rqbit-unflattened
- tests.fetchurl.header
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.testers.runCommand.bork

---

Error logs: `x86_64-linux`

tests.fetchtorrent.http-link
<pre>[2025-10-13 15:19:15.019] UDP: Please add the line &quot;net.core.wmem_max = 1048576&quot; to /etc/sysctl.conf
[2025-10-13 15:19:15.019] DHT: Generating new id
[2025-10-13 15:19:15.068] web: will verify tracker certs using envvar CURL_CA_BUNDLE: none
[2025-10-13 15:19:15.068] web: NB: this only works if you built against libcurl with openssl or gnutls, NOT nss
[2025-10-13 15:19:15.068] web: NB: invalid certs will show up as &#x27;Could not connect to tracker&#x27; like many other errors
[2025-10-13 15:19:15.352] Port Forwarding (NAT-PMP): initnatpmp succeeded (0)
[2025-10-13 15:19:15.352] Port Forwarding (NAT-PMP): sendpublicaddressrequest succeeded (2)
[2025-10-13 15:19:17.388] Port Forwarding (UPnP): Found Internet Gateway Device &quot;http://192.168.1.1:49152/upnp/control/WANIPConnection0&quot;
[2025-10-13 15:19:17.388] Port Forwarding (UPnP): Local Address is &quot;192.168.1.84&quot;
[2025-10-13 15:19:17.730] Port Forwarding (UPnP): Port forwarding through &quot;http://192.168.1.1:49152/upnp/control/WANIPConnection0&quot;, service &quot;urn:schemas-upnp-org:service:WANIPConnection:1&quot;. (local address: 192.168.1.84:53376)
[2025-10-13 15:19:17.730] Port Forwarding (UPnP): Port forwarding successful!
[2025-10-13 15:19:17.730] Port Forwarding: State changed from &quot;Not forwarded&quot; to &quot;Forwarded&quot;
[2025-10-13 15:19:39.187] DHT: Attempting bootstrap from dht.transmissionbt.com
Failed opening torrent file `https://webtorrent.io/torrents/sintel.torrent&#x27;
[2025-10-13 15:20:16.092] DHT: Not saving nodes, DHT not ready
[2025-10-13 15:20:16.092] Port Forwarding: Stopped
[2025-10-13 15:20:16.382] Port Forwarding (UPnP): Stopping port forwarding through &quot;http://192.168.1.1:49152/upnp/control/WANIPConnection0&quot;, service &quot;urn:schemas-upnp-org:service:WANIPConnection:1&quot;
[2025-10-13 15:20:16.382] Port Forwarding: State changed from &quot;Forwarded&quot; to &quot;Not forwarded&quot;
/nix/store/6bl5sf1v415n7r75crrf2nnd5177ri8i-source-salted-jp6qccm54p2i
/nix/store/6bl5sf1v415n7r75crrf2nnd5177ri8i-source-salted-jp6qccm54p2i/downloadedDirectory</pre>

tests.fetchtorrent.http-link-rqbit
<pre>2025-10-13T15:19:14.910633Z  INFO rqbit: increased open file limit limit=1048576
2025-10-13T15:19:14.929454Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:49861/: error sending request
2025-10-13T15:19:14.929500Z  INFO librqbit::session: Listening on 0.0.0.0:4240 for incoming peer connections
2025-10-13T15:19:14.929518Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:43550
2025-10-13T15:19:14.929523Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302db8ad1b579aa98fbe46282e49
2025-10-13T15:19:14.945971Z  INFO rqbit: starting HTTP API at http://127.0.0.1:49861
2025-10-13T15:20:15.061111Z ERROR rqbit: error adding &quot;https://webtorrent.io/torrents/sintel.torrent&quot;: GET https://webtorrent.io/torrents/sintel.torrent returned 504 Gateway Timeout
2025-10-13T15:20:15.062004Z ERROR rqbit: error running rqbit: no torrents were added</pre>

tests.fetchtorrent.http-link-rqbit-unflattened
<pre>2025-10-13T15:19:14.924697Z  INFO rqbit: increased open file limit limit=1048576
2025-10-13T15:19:14.941956Z  WARN rqbit: Error checking HTTP API at http://127.0.0.1:53960/: error sending request
2025-10-13T15:19:14.941990Z  INFO librqbit::session: Listening on 0.0.0.0:4241 for incoming peer connections
2025-10-13T15:19:14.942003Z  INFO librqbit_dht::dht: DHT listening on 0.0.0.0:35934
2025-10-13T15:19:14.942006Z  INFO librqbit_dht::dht: starting up DHT with peer id 2d7251353331302dfc3c086c8cca5047aadc7a3b
2025-10-13T15:19:14.959294Z  INFO rqbit: starting HTTP API at http://127.0.0.1:53960
2025-10-13T15:20:15.071586Z ERROR rqbit: error adding &quot;https://webtorrent.io/torrents/sintel.torrent&quot;: GET https://webtorrent.io/torrents/sintel.torrent returned 504 Gateway Timeout
2025-10-13T15:20:15.072415Z ERROR rqbit: error running rqbit: no torrents were added</pre>
