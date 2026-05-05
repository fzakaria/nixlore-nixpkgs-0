From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dummyhttp: 1.1.2 -> 1.1.3
Date: Tue, 05 May 2026 12:10:24 +0000
Message-ID: <513622.c4379053372@nixpkgs.nixlore.dev>
In-Reply-To: <513622@nixpkgs.nixlore.dev>
References: <513622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513622#issuecomment-4379053372
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513622`
Commit: `be7b427b0209ab29db4c75ce8fef2eaf0f4edd45`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- dummyhttp

---

Error logs: `x86_64-linux`

dummyhttp
<pre>test serves_requests_with_no_options::case_6_patch ... ok
test returns_custom_delay::case_4_delete ... ok
test returns_custom_delay::case_2_post ... ok
test returns_custom_delay::case_5_options ... ok
test returns_custom_delay::case_6_patch ... ok
test returns_custom_delay::case_1_get ... ok
test returns_custom_delay::case_3_put ... ok

failures:

---- returns_templated_body::case_2_post stdout ----
Error: reqwest::Error { kind: Request, url: &quot;http://localhost:33019/&quot;, source: hyper_util::client::legacy::Error(Connect, ConnectError(&quot;tcp connect error&quot;, 127.0.0.1:33019, Os { code: 111, kind: ConnectionRefused, message: &quot;Connection refused&quot; })) }

failures:
    returns_templated_body::case_2_post

test result: FAILED. 35 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 1.12s

error: test failed, to rerun pass `--test requests`</pre>
