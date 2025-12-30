From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.feedparser: clean up
Date: Tue, 30 Dec 2025 03:28:51 +0000
Message-ID: <475185.c3698198660@nixpkgs.nixlore.dev>
In-Reply-To: <475185@nixpkgs.nixlore.dev>
References: <475185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475185#issuecomment-3698198660
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475185`
Commit: `0392f3f901d4bdfa2929a42b39fd333d75e09757`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- netbox_4_2
- netbox_4_3
- tartube
- tartube.dist

  :x: 1 package failed to build:

- calibre-no-speech

  :white_check_mark: 144 packages built:

- appdaemon
- appdaemon.dist
- calibre
- canto-curses
- canto-curses.dist
- canto-daemon
- canto-daemon.dist
- comic-mandown
- comic-mandown.dist
- flexget
- flexget.dist
- foxtrotgps
- gpodder
- greg
- greg.dist
- home-assistant-component-tests.abode
- home-assistant-component-tests.feedreader
- lastversion (python313Packages.lastversion)
- lastversion.dist (python313Packages.lastversion.dist)
- netbox (netbox_4_4)
- newelle
- octoprint
- octoprint.dist
- offpunk
- offpunk.dist
- papis (python313Packages.papis)
- papis.dist (python313Packages.papis.dist)
- pubs
- pubs.dist
- python312Packages.arxiv
- python312Packages.arxiv.dist
- python312Packages.brainflow
- python312Packages.brainflow.dist
- python312Packages.feedparser
- python312Packages.feedparser.dist
- python312Packages.jaraco-abode
- python312Packages.jaraco-abode.dist
- python312Packages.jaraco-net
- python312Packages.jaraco-net.dist
- python312Packages.lastversion
- python312Packages.lastversion.dist
- python312Packages.limnoria
- python312Packages.limnoria.dist
- python312Packages.mandown
- python312Packages.mandown.dist
- python312Packages.mkdocs-rss-plugin
- python312Packages.mkdocs-rss-plugin.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.newspaper3k
- python312Packages.newspaper3k.dist
- python312Packages.nikola
- python312Packages.nikola.dist
- python312Packages.nptyping
- python312Packages.nptyping.dist
- python312Packages.papis
- python312Packages.papis.dist
- python312Packages.rsskey
- python312Packages.rsskey.dist
- python313Packages.arxiv
- python313Packages.arxiv.dist
- python313Packages.brainflow
- python313Packages.brainflow.dist
- python313Packages.feedparser
- python313Packages.feedparser.dist
- python313Packages.jaraco-abode
- python313Packages.jaraco-abode.dist
- python313Packages.jaraco-net
- python313Packages.jaraco-net.dist
- python313Packages.limnoria
- python313Packages.limnoria.dist
- python313Packages.mandown
- python313Packages.mandown.dist
- python313Packages.mkdocs-rss-plugin
- python313Packages.mkdocs-rss-plugin.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python313Packages.newspaper3k
- python313Packages.newspaper3k.dist
- python313Packages.nikola
- python313Packages.nikola.dist
- python313Packages.nptyping
- python313Packages.nptyping.dist
- python313Packages.rsskey
- python313Packages.rsskey.dist
- quodlibet
- quodlibet-full
- quodlibet-full.dist
- quodlibet-full.doc
- quodlibet-without-gst-plugins
- quodlibet-without-gst-plugins.dist
- quodlibet-without-gst-plugins.doc
- quodlibet-xine
- quodlibet-xine-full
- quodlibet-xine-full.dist
- quodlibet-xine-full.doc
- quodlibet-xine.dist
- quodlibet-xine.doc
- quodlibet.dist
- quodlibet.doc
- rss2email
- rss2email.dist
- rss2email.doc
- rss2email.man
- rsstail-py
- rsstail-py.dist
- sabnzbd
- tartube-yt-dlp
- tartube-yt-dlp.dist
- unbook

---

Error logs: `x86_64-linux`

calibre-no-speech
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/calibre-8.14.0/src/calibre/scraper/test_fetch_backend.py&quot;, line 96, in test_recipe_browser_qt
    self.do_recipe_browser_test(Browser)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/build/calibre-8.14.0/src/calibre/scraper/test_fetch_backend.py&quot;, line 159, in do_recipe_browser_test
    r = get(&#x27;/redirect&#x27;)
  File &quot;/build/calibre-8.14.0/src/calibre/scraper/test_fetch_backend.py&quot;, line 118, in get
    raw = res.read()
  File &quot;/build/calibre-8.14.0/src/calibre/scraper/qt.py&quot;, line 57, in read
    self._wait()
    ~~~~~~~~~~^^
  File &quot;/build/calibre-8.14.0/src/calibre/scraper/qt.py&quot;, line 52, in _wait
    raise ex
urllib.error.URLError: &lt;urlopen error NetworkError.RemoteHostClosedError: Connection closed&gt;

----------------------------------------------------------------------
Ran 344 tests in 690.013s

FAILED (errors=1, skipped=10)</pre>
