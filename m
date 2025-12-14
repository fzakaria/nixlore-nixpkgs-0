From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.108.0 -> 0.109.1
Date: Sun, 14 Dec 2025 12:20:23 +0000
Message-ID: <467152.c3650857846@nixpkgs.nixlore.dev>
In-Reply-To: <467152@nixpkgs.nixlore.dev>
References: <467152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467152#issuecomment-3650857846
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467152`
Commit: `24ce18b911f2819a145b7e3a167376055eef5fb4`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat
- nushell
- nushellPlugins.formats
- nushellPlugins.polars
- nushellPlugins.query
- tests.writers.simple.nu

  :white_check_mark: 1 package built:

- nushellPlugins.gstat

---

Error logs: `x86_64-linux`

nushell
<pre>cp: cannot create directory &#x27;nushell-0.109.1-vendor/yansi-1.0.1&#x27;: No space left on device
cp: cannot create directory &#x27;nushell-0.109.1-vendor/yoke-0.7.5&#x27;: No space left on device
cp: cannot create directory &#x27;nushell-0.109.1-vendor/yoke-derive-0.7.5&#x27;: No space left on device
cp: cannot create directory &#x27;nushell-0.109.1-vendor/zerocopy-0.7.35&#x27;: No space left on device
cp: cannot create directory &#x27;nushell-0.109.1-vendor/zerocopy-0.8.23&#x27;: No space left on device
cp: cannot create directory &#x27;nushell-0.109.1-vendor/zerocopy-derive-0.7.35&#x27;: No space left on device
cp: cannot create directory &#x27;nushell-0.109.1-vendor/zerocopy-derive-0.8.23&#x27;: No space left on device
cp: cannot create directory &#x27;nushell-0.109.1-vendor/zerofrom-0.1.5&#x27;: No space left on device
cp: cannot create directory &#x27;nushell-0.109.1-vendor/zerofrom-derive-0.1.5&#x27;: No space left on device
cp: cannot create directory &#x27;nushell-0.109.1-vendor/zeroize-1.8.1&#x27;: No space left on device
cp: cannot create directory &#x27;nushell-0.109.1-vendor/zerovec-0.10.4&#x27;: No space left on device
cp: cannot create directory &#x27;nushell-0.109.1-vendor/zerovec-0.11.4&#x27;: No space left on device
cp: cannot create directory &#x27;nushell-0.109.1-vendor/zerovec-derive-0.10.3&#x27;: No space left on device
cp: cannot create directory &#x27;nushell-0.109.1-vendor/zip-4.1.0&#x27;: No space left on device
cp: cannot create directory &#x27;nushell-0.109.1-vendor/zlib-rs-0.5.1&#x27;: No space left on device
cp: cannot create directory &#x27;nushell-0.109.1-vendor/zopfli-0.8.1&#x27;: No space left on device
cp: cannot create directory &#x27;nushell-0.109.1-vendor/zstd-0.13.2&#x27;: No space left on device
cp: cannot create directory &#x27;nushell-0.109.1-vendor/zstd-safe-7.2.1&#x27;: No space left on device
cp: cannot create directory &#x27;nushell-0.109.1-vendor/zstd-sys-2.0.13+zstd.1.5.6&#x27;: No space left on device
cp: cannot create directory &#x27;nushell-0.109.1-vendor/.cargo&#x27;: No space left on device</pre>

nushellPlugins.formats
<pre>cp: cannot create directory &#x27;nu_plugin_formats-0.109.1-vendor/yansi-1.0.1&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_formats-0.109.1-vendor/yoke-0.7.5&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_formats-0.109.1-vendor/yoke-derive-0.7.5&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_formats-0.109.1-vendor/zerocopy-0.7.35&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_formats-0.109.1-vendor/zerocopy-0.8.23&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_formats-0.109.1-vendor/zerocopy-derive-0.7.35&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_formats-0.109.1-vendor/zerocopy-derive-0.8.23&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_formats-0.109.1-vendor/zerofrom-0.1.5&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_formats-0.109.1-vendor/zerofrom-derive-0.1.5&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_formats-0.109.1-vendor/zeroize-1.8.1&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_formats-0.109.1-vendor/zerovec-0.10.4&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_formats-0.109.1-vendor/zerovec-0.11.4&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_formats-0.109.1-vendor/zerovec-derive-0.10.3&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_formats-0.109.1-vendor/zip-4.1.0&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_formats-0.109.1-vendor/zlib-rs-0.5.1&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_formats-0.109.1-vendor/zopfli-0.8.1&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_formats-0.109.1-vendor/zstd-0.13.2&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_formats-0.109.1-vendor/zstd-safe-7.2.1&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_formats-0.109.1-vendor/zstd-sys-2.0.13+zstd.1.5.6&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_formats-0.109.1-vendor/.cargo&#x27;: No space left on device</pre>

nushellPlugins.polars
<pre>cp: cannot create directory &#x27;nu_plugin_polars-0.109.1-vendor/yansi-1.0.1&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_polars-0.109.1-vendor/yoke-0.7.5&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_polars-0.109.1-vendor/yoke-derive-0.7.5&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_polars-0.109.1-vendor/zerocopy-0.7.35&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_polars-0.109.1-vendor/zerocopy-0.8.23&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_polars-0.109.1-vendor/zerocopy-derive-0.7.35&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_polars-0.109.1-vendor/zerocopy-derive-0.8.23&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_polars-0.109.1-vendor/zerofrom-0.1.5&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_polars-0.109.1-vendor/zerofrom-derive-0.1.5&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_polars-0.109.1-vendor/zeroize-1.8.1&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_polars-0.109.1-vendor/zerovec-0.10.4&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_polars-0.109.1-vendor/zerovec-0.11.4&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_polars-0.109.1-vendor/zerovec-derive-0.10.3&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_polars-0.109.1-vendor/zip-4.1.0&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_polars-0.109.1-vendor/zlib-rs-0.5.1&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_polars-0.109.1-vendor/zopfli-0.8.1&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_polars-0.109.1-vendor/zstd-0.13.2&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_polars-0.109.1-vendor/zstd-safe-7.2.1&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_polars-0.109.1-vendor/zstd-sys-2.0.13+zstd.1.5.6&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_polars-0.109.1-vendor/.cargo&#x27;: No space left on device</pre>

nushellPlugins.query
<pre>cp: cannot create directory &#x27;nu_plugin_query-0.109.1-vendor/yansi-1.0.1&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_query-0.109.1-vendor/yoke-0.7.5&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_query-0.109.1-vendor/yoke-derive-0.7.5&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_query-0.109.1-vendor/zerocopy-0.7.35&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_query-0.109.1-vendor/zerocopy-0.8.23&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_query-0.109.1-vendor/zerocopy-derive-0.7.35&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_query-0.109.1-vendor/zerocopy-derive-0.8.23&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_query-0.109.1-vendor/zerofrom-0.1.5&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_query-0.109.1-vendor/zerofrom-derive-0.1.5&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_query-0.109.1-vendor/zeroize-1.8.1&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_query-0.109.1-vendor/zerovec-0.10.4&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_query-0.109.1-vendor/zerovec-0.11.4&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_query-0.109.1-vendor/zerovec-derive-0.10.3&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_query-0.109.1-vendor/zip-4.1.0&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_query-0.109.1-vendor/zlib-rs-0.5.1&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_query-0.109.1-vendor/zopfli-0.8.1&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_query-0.109.1-vendor/zstd-0.13.2&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_query-0.109.1-vendor/zstd-safe-7.2.1&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_query-0.109.1-vendor/zstd-sys-2.0.13+zstd.1.5.6&#x27;: No space left on device
cp: cannot create directory &#x27;nu_plugin_query-0.109.1-vendor/.cargo&#x27;: No space left on device</pre>
