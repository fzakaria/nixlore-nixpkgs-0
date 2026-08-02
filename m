From: "KarlEricsson" <KarlEricsson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ketch: 0.12.0 -> 0.14.0
Date: Sun, 02 Aug 2026 16:53:47 +0000
Message-ID: <547994.c5159376838@nixpkgs.nixlore.dev>
In-Reply-To: <547994@nixpkgs.nixlore.dev>
References: <547994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547994#issuecomment-5159376838
X-GitHub-Login: KarlEricsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547994`
Commit: `03e94d51733d56007c951dd132da43b67a7d3c44`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- ketch

---

ketch
<pre>    --- FAIL: TestRunConfigSetNeverEchoesSecrets/keenable_api_keys (0.00s)
        config_test.go:106: mkdir /homeless-shelter: read-only file system
    --- FAIL: TestRunConfigSetNeverEchoesSecrets/context7_api_key (0.00s)
        config_test.go:106: mkdir /homeless-shelter: read-only file system
    --- FAIL: TestRunConfigSetNeverEchoesSecrets/github_token (0.00s)
        config_test.go:106: mkdir /homeless-shelter: read-only file system
Error: --force-browser requires a configured browser (set with: ketch config set browser chrome): no browser configured (set with: ketch config set browser chrome)
Error: CSS selector extraction is not supported for PDF documents
Error: raw output is not supported for PDF documents
Error: raw output is not supported for PDF documents
Error: CSS selector extraction is not supported for PDF documents
Error: scrape failed: PDF extraction failed for http://127.0.0.1:52805/scanned.pdf: PDF contains no extractable text; hint: configure external_pdf_to_md_converter_command with an OCR-capable converter
Error: --raw cannot be combined with --select (select is extraction-oriented)
Error: --raw cannot be combined with --trim (trim is markdown-specific)
&lt;!doctype html&gt;
&lt;html&gt;&lt;head&gt;&lt;title&gt;Pricing&lt;/title&gt;&lt;/head&gt;
&lt;body&gt;&lt;main&gt;&lt;h1&gt;Endpoint Pricing&lt;/h1&gt;&lt;p&gt;OpenAI gpt-4-turbo $10/$30 per 1M tokens&lt;/p&gt;&lt;/main&gt;&lt;/body&gt;&lt;/html&gt;
FAIL
FAIL	github.com/1broseidon/ketch/cmd	0.705s
FAIL</pre>
