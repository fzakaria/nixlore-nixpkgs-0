From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] chromium,chromedriver: 152.0.7977.64 -> 152.0.7977.75
Date: Wed, 02 Sep 2026 15:02:57 +0000
Message-ID: <559117.r5091394943@nixpkgs.nixlore.dev>
In-Reply-To: <559117@nixpkgs.nixlore.dev>
References: <559117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559117#pullrequestreview-5091394943
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 559117 --additional-package nixosTests.chromium`
Commit: `c5fb391d1001debe7206f4ffba5a8638fa9424c5`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- repath-studio

  :white_check_mark: 1 test built:

- nixosTests.chromium

  :white_check_mark: 22 packages built:

- authentik
- aws-azure-login
- chromedriver
- chromium
- decktape
- flaresolverr
- google-lighthouse
- gotenberg
- grafana-kiosk
- html2pdf
- mermaid-cli
- mermaid-filter
- percollate
- puppeteer-cli
- selendroid
- selenium-server-standalone
- sharedown
- single-file-cli
- sitespeed-io
- undetected-chromedriver
- vhs
- wayback

---

repath-studio
<pre>  87 |   [opts env sym]
  88 |   {:pre [(map? env) (symbol? sym)]}
--------------------------------------------------------------------------------
npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
02 09 2026 14:59:32.719:INFO [karma-server]: Karma v6.4.4 server started at http://localhost:9876/
02 09 2026 14:59:32.721:INFO [launcher]: Launching browsers ChromeHeadlessNoSandbox with concurrency unlimited
02 09 2026 14:59:32.728:INFO [launcher]: Starting browser ChromeHeadless
02 09 2026 14:59:33.066:INFO [Chrome Headless 152.0.0.0 (Linux 0.0.0)]: Connected on socket PS_Atx1Ij0GGW17dAAAB with id 48688586
LOG: &#x27;Testing a11y-test&#x27;
.
LOG: &#x27;Testing action-test&#x27;
.
LOG: &#x27;Testing app-test&#x27;
..02 09 2026 15:00:05.042:WARN [Chrome Headless 152.0.0.0 (Linux 0.0.0)]: Disconnected (0 times) reconnect failed before timeout of 2000ms (ping timeout)

Chrome Headless 152.0.0.0 (Linux 0.0.0) ERROR
  Disconnected reconnect failed before timeout of 2000ms (ping timeout)
Chrome Headless 152.0.0.0 (Linux 0.0.0): Executed 4 of 79 DISCONNECTED (25.677 secs / 5.695 secs)</pre>

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
