From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] chromium,chromedriver: 152.0.7977.75 -> 152.0.7977.82
Date: Fri, 04 Sep 2026 09:24:58 +0000
Message-ID: <559687.r5111262782@nixpkgs.nixlore.dev>
In-Reply-To: <559687@nixpkgs.nixlore.dev>
References: <559687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559687#pullrequestreview-5111262782
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 559687 --additional-package nixosTests.chromium`
Commit: `28c50a5c65d1477e0b936dd32b7751023c6938c9`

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
04 09 2026 09:23:09.532:INFO [karma-server]: Karma v6.4.4 server started at http://localhost:9876/
04 09 2026 09:23:09.534:INFO [launcher]: Launching browsers ChromeHeadlessNoSandbox with concurrency unlimited
04 09 2026 09:23:09.541:INFO [launcher]: Starting browser ChromeHeadless
04 09 2026 09:23:09.904:INFO [Chrome Headless 152.0.0.0 (Linux 0.0.0)]: Connected on socket cx7HIWfpFQkvT7qpAAAB with id 61060536
LOG: &#x27;Testing a11y-test&#x27;
.
LOG: &#x27;Testing action-test&#x27;
.
LOG: &#x27;Testing app-test&#x27;
..04 09 2026 09:23:41.868:WARN [Chrome Headless 152.0.0.0 (Linux 0.0.0)]: Disconnected (0 times) reconnect failed before timeout of 2000ms (ping timeout)

Chrome Headless 152.0.0.0 (Linux 0.0.0) ERROR
  Disconnected reconnect failed before timeout of 2000ms (ping timeout)
Chrome Headless 152.0.0.0 (Linux 0.0.0): Executed 4 of 79 DISCONNECTED (25.934 secs / 5.729 secs)</pre>

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
