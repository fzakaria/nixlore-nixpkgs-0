From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tldextract: 5.3.1 -> 5.3.2
Date: Sat, 15 Aug 2026 12:49:07 +0000
Message-ID: <552943.c5302300965@nixpkgs.nixlore.dev>
In-Reply-To: <552943@nixpkgs.nixlore.dev>
References: <552943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552943#issuecomment-5302300965
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552943`
Commit: `aaf93fd22258551d16e203d0c036aa3be8a0042d`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- cewler
- faraday-agent-dispatcher
- python314Packages.scrapy

  :white_check_mark: 46 packages built:

- altdns
- baddns
- bbot
- certbot-full
- cloudhunter
- corsair
- decode-spam-headers
- faraday-cli
- ghauri
- lexicon
- luminaut
- mov-cli
- newelle
- packj
- prowler
- python313Packages.asyncwhois
- python313Packages.beets-audible
- python313Packages.certbot-dns-ovh
- python313Packages.corsair-scan
- python313Packages.dns-lexicon
- python313Packages.faraday-plugins
- python313Packages.msticpy
- python313Packages.newspaper3k
- python313Packages.scrapy
- python313Packages.shodan
- python313Packages.surt
- python313Packages.tldextract
- python314Packages.asyncwhois
- python314Packages.beets-audible
- python314Packages.certbot-dns-ovh
- python314Packages.corsair-scan
- python314Packages.dns-lexicon
- python314Packages.faraday-plugins
- python314Packages.msticpy
- python314Packages.newspaper3k
- python314Packages.shodan
- python314Packages.surt
- python314Packages.tldextract
- qutebrowser
- sewer
- theharvester
- trevorspray
- waymore
- wtfis
- xnldorker
- xnlinkfinder

---

python314Packages.scrapy
<pre>            spawn.match_index = None
            msg = str(spawn)
            msg += &#x27;\nsearcher: %s&#x27; % self.searcher
            if err is not None:
                msg = str(err) + &#x27;\n&#x27; + msg

            exc = TIMEOUT(msg)
            exc.__cause__ = None    # in Python 3.x we can use &quot;raise exc from None&quot;
&gt;           raise exc
E           pexpect.exceptions.TIMEOUT: &lt;pexpect.popen_spawn.PopenSpawn object at 0x7fffe4c80190&gt;
E           searcher: searcher_string:
E               0: b&#x27;Spider closed (shutdown)&#x27;
E           &lt;pexpect.popen_spawn.PopenSpawn object at 0x7fffe4c80190&gt;
E           searcher: searcher_string:
E               0: b&#x27;Spider closed (shutdown)&#x27;

/nix/store/mbh46f0h2slrmn98lvf3rhxm4359yw17-python3.14-pexpect-4.9.0/lib/python3.14/site-packages/pexpect/expect.py:144: TIMEOUT
=========================== short test summary info ============================
FAILED tests/test_crawler_subprocess.py::TestCrawlerProcessSubprocess::test_shutdown_graceful_no_stop - pexpect.exceptions.TIMEOUT: &lt;pexpect.popen_spawn.PopenSpawn object at 0x7ff...
===== 1 failed, 3698 passed, 445 skipped, 19 xfailed in 105.50s (0:01:45) ======</pre>
