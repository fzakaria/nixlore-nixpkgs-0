From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] rustc_1_98: use llvmPackages_22
Date: Tue, 03 Nov 2026 11:28:44 +0000
Message-ID: <582229.c6602622910@nixpkgs.nixlore.dev>
In-Reply-To: <582229@nixpkgs.nixlore.dev>
References: <582229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582229#issuecomment-6602622910
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · f8f463011762f44b241c63b419af9fa099d0a970 → 6787b0ed0b71d37ca74a81afad1571441d784830

Expand this for a reproducible command.
```sh
npb --base f8f463011762f44b241c63b419af9fa099d0a970 --head 0d69674e60c2fc432cb1a676d34583196c5e9b91 --patch 0d69674e60c2fc432cb1a676d34583196c5e9b91...6787b0ed0b71d37ca74a81afad1571441d784830 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 35 packages
- `authentik`
- `aws-azure-login.tests.aws-azure-login`
- `aws-azure-login`
- `chromedriver.tests.version`
- `chromedriver`
- `chromium`
- `decktape`
- `flaresolverr.tests.smoke-test`
- `flaresolverr`
- `gleam`
- `google-lighthouse`
- `gotenberg.tests.gotenberg`
- `gotenberg`
- `grafana-kiosk`
- `html2pdf`
- `mermaid-cli`
- `mermaid-filter`
- `percollate`
- `puppeteer-cli`
- `repath-studio.tests.repath-studio`
- `repath-studio`
- `selendroid`
- `selenium-server-standalone`
- `sharedown`
- `single-file-cli`
- `sitespeed-io`
- `undetected-chromedriver.tests.version`
- `undetected-chromedriver`
- `ungoogled-chromium`
- `vhs`
- `vscode-extensions.yzane.markdown-pdf`
- `wayback`
- `zed-editor-fhs`
- `zed-editor.tests.remoteServerVersion`
- `zed-editor`

### `aarch64-linux`

✅ → ✅ · 35 packages
- `authentik`
- `aws-azure-login.tests.aws-azure-login`
- `aws-azure-login`
- `chromedriver.tests.version`
- `chromedriver`
- `chromium`
- `decktape`
- `flaresolverr.tests.smoke-test`
- `flaresolverr`
- `gleam`
- `google-lighthouse`
- `gotenberg.tests.gotenberg`
- `gotenberg`
- `grafana-kiosk`
- `html2pdf`
- `mermaid-cli`
- `mermaid-filter`
- `percollate`
- `puppeteer-cli`
- `repath-studio.tests.repath-studio`
- `repath-studio`
- `selendroid`
- `selenium-server-standalone`
- `sharedown`
- `single-file-cli`
- `sitespeed-io`
- `undetected-chromedriver.tests.version`
- `undetected-chromedriver`
- `ungoogled-chromium`
- `vhs`
- `vscode-extensions.yzane.markdown-pdf`
- `wayback`
- `zed-editor-fhs`
- `zed-editor.tests.remoteServerVersion`
- `zed-editor`

### `aarch64-darwin`

✅ → ✅ · 3 packages
- `gleam`
- `zed-editor.tests.remoteServerVersion`
- `zed-editor`
