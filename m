From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] chromium,chromedriver: 151.0.7922.173 -> 152.0.7977.64
Date: Wed, 26 Aug 2026 21:42:06 +0000
Message-ID: <556781.r5035318517@nixpkgs.nixlore.dev>
In-Reply-To: <556781@nixpkgs.nixlore.dev>
References: <556781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556781#pullrequestreview-5035318517
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A chromium -A chromedriver -A nixosTests.chromium --system aarch64-linux
/nix/store/57v5hzbjfb9zj0hlaminpwfcvwnbjw7v-chromium-152.0.7977.64
/nix/store/p1zpaf7r3p75m4ym9cgpf1b5hshk8dad-chromedriver-unwrapped-152.0.7977.64
/nix/store/hwz77mwbbcynrw1295qlg0l96dvn262i-vm-test-run-chromium-stable
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 556781 --additional-package nixosTests.chromium`
Commit: `de8b9e409155f43996dcdb3bb7ffa5352deedf3e`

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
26 08 2026 21:36:13.369:INFO [karma-server]: Karma v6.4.4 server started at http://localhost:9876/
26 08 2026 21:36:13.370:INFO [launcher]: Launching browsers ChromeHeadlessNoSandbox with concurrency unlimited
26 08 2026 21:36:13.378:INFO [launcher]: Starting browser ChromeHeadless
26 08 2026 21:36:13.810:INFO [Chrome Headless 152.0.0.0 (Linux 0.0.0)]: Connected on socket jDqWnHdNWKh2dMkhAAAB with id 36763505
LOG: &#x27;Testing a11y-test&#x27;
.
LOG: &#x27;Testing action-test&#x27;
.
LOG: &#x27;Testing app-test&#x27;
..26 08 2026 21:36:45.783:WARN [Chrome Headless 152.0.0.0 (Linux 0.0.0)]: Disconnected (0 times) reconnect failed before timeout of 2000ms (ping timeout)

Chrome Headless 152.0.0.0 (Linux 0.0.0) ERROR
  Disconnected reconnect failed before timeout of 2000ms (ping timeout)
Chrome Headless 152.0.0.0 (Linux 0.0.0): Executed 4 of 79 DISCONNECTED (25.449 secs / 5.706 secs)</pre>

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
