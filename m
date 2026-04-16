From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakatime-cli: 2.2.0 -> 2.3.0
Date: Thu, 16 Apr 2026 17:30:57 +0000
Message-ID: <510658.c4262128334@nixpkgs.nixlore.dev>
In-Reply-To: <510658@nixpkgs.nixlore.dev>
References: <510658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510658#issuecomment-4262128334
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510658`
Commit: [`e4e10af5627b5aab82b7d301aa84292d2d65fb75`](https://github.com/NixOS/nixpkgs/commit/e4e10af5627b5aab82b7d301aa84292d2d65fb75) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e4e10af5627b5aab82b7d301aa84292d2d65fb75..pull/510658/head))
Merge: [`e451f6ea275ba0441ec3d278ac841f0138141acf`](https://github.com/NixOS/nixpkgs/commit/e451f6ea275ba0441ec3d278ac841f0138141acf)

Logs: https://github.com/kybe236/nixpkgs-review-gha/actions/runs/24524089673

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- fishPlugins.wakatime-fish
- wakatime-cli

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- fishPlugins.wakatime-fish
- wakatime-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- fishPlugins.wakatime-fish
- wakatime-cli

---

Error logs: `x86_64-darwin`

wakatime-cli
<pre>ok  	github.com/wakatime/wakatime-cli/pkg/log/setup	0.580s
ok  	github.com/wakatime/wakatime-cli/pkg/offline	1.030s
ok  	github.com/wakatime/wakatime-cli/pkg/output	0.447s
{&quot;level&quot;:&quot;warn&quot;,&quot;now&quot;:&quot;2026-04-16T17:30:22Z&quot;,&quot;caller&quot;:&quot;params/params.go:1470&quot;,&quot;func&quot;:&quot;github.com/wakatime/wakatime-cli/pkg/params.parseBoolOrRegexList&quot;,&quot;message&quot;:&quot;failed to compile regex pattern \&quot;(?i)[\&quot;, it will be ignored&quot;,&quot;version&quot;:&quot;2.3.0&quot;,&quot;os/arch&quot;:&quot;unset/unset&quot;}
{&quot;level&quot;:&quot;warn&quot;,&quot;now&quot;:&quot;2026-04-16T17:30:22Z&quot;,&quot;caller&quot;:&quot;params/params.go:1470&quot;,&quot;func&quot;:&quot;github.com/wakatime/wakatime-cli/pkg/params.parseBoolOrRegexList&quot;,&quot;message&quot;:&quot;failed to compile regex pattern \&quot;(?i)[\&quot;, it will be ignored&quot;,&quot;version&quot;:&quot;2.3.0&quot;,&quot;os/arch&quot;:&quot;unset/unset&quot;}
printf: warning: ignoring excess arguments, starting with &#x27;&gt;&amp;2&#x27;
--- FAIL: TestLoadParams_APIKey_FromVault_Err_Darwin (0.04s)
    params_test.go:2269:
        	Error Trace:	/nix/build/nix-26343-2823830582/source/pkg/params/params_test.go:2269
        	Error:      	Error message not equal:
        	            	expected: &quot;failed to read api key from vault: exit status 1&quot;
        	            	actual  : &quot;invalid api key format&quot;
        	Test:       	TestLoadParams_APIKey_FromVault_Err_Darwin
{&quot;level&quot;:&quot;warn&quot;,&quot;now&quot;:&quot;2026-04-16T17:30:22Z&quot;,&quot;caller&quot;:&quot;params/params.go:474&quot;,&quot;func&quot;:&quot;github.com/wakatime/wakatime-cli/pkg/params.loadBackoffParams&quot;,&quot;message&quot;:&quot;failed to parse backoff_at: parsing time \&quot;2021-08-30\&quot; as \&quot;2006-01-02T15:04:05Z07:00\&quot;: cannot parse \&quot;\&quot; as \&quot;T\&quot;&quot;,&quot;version&quot;:&quot;2.3.0&quot;,&quot;os/arch&quot;:&quot;unset/unset&quot;}
{&quot;level&quot;:&quot;warn&quot;,&quot;now&quot;:&quot;2026-04-16T17:30:22Z&quot;,&quot;caller&quot;:&quot;params/params.go:895&quot;,&quot;func&quot;:&quot;github.com/wakatime/wakatime-cli/pkg/params.LoadOfflineParams&quot;,&quot;message&quot;:&quot;argument --heartbeat-rate-limit-seconds must be zero or a positive integer number, got -1&quot;,&quot;version&quot;:&quot;2.3.0&quot;,&quot;os/arch&quot;:&quot;unset/unset&quot;}
{&quot;level&quot;:&quot;warn&quot;,&quot;now&quot;:&quot;2026-04-16T17:30:22Z&quot;,&quot;caller&quot;:&quot;params/params.go:926&quot;,&quot;func&quot;:&quot;github.com/wakatime/wakatime-cli/pkg/params.LoadOfflineParams&quot;,&quot;message&quot;:&quot;failed to parse heartbeats_last_sent_at: parsing time \&quot;2021-08-30\&quot; as \&quot;2006-01-02T15:04:05Z07:00\&quot;: cannot parse \&quot;\&quot; as \&quot;T\&quot;&quot;,&quot;version&quot;:&quot;2.3.0&quot;,&quot;os/arch&quot;:&quot;unset/unset&quot;}
{&quot;level&quot;:&quot;warn&quot;,&quot;now&quot;:&quot;2026-04-16T17:30:22Z&quot;,&quot;caller&quot;:&quot;params/params.go:910&quot;,&quot;func&quot;:&quot;github.com/wakatime/wakatime-cli/pkg/params.LoadOfflineParams&quot;,&quot;message&quot;:&quot;argument --sync-offline-activity must be zero or a positive integer number, got -1&quot;,&quot;version&quot;:&quot;2.3.0&quot;,&quot;os/arch&quot;:&quot;unset/unset&quot;}
FAIL
FAIL	github.com/wakatime/wakatime-cli/pkg/params	0.917s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- fishPlugins.wakatime-fish
- wakatime-cli

---

Error logs: `aarch64-darwin`

wakatime-cli
<pre>ok  	github.com/wakatime/wakatime-cli/pkg/log/setup	0.008s
ok  	github.com/wakatime/wakatime-cli/pkg/offline	0.384s
ok  	github.com/wakatime/wakatime-cli/pkg/output	0.009s
{&quot;level&quot;:&quot;warn&quot;,&quot;now&quot;:&quot;2026-04-16T17:26:37Z&quot;,&quot;caller&quot;:&quot;params/params.go:1470&quot;,&quot;func&quot;:&quot;github.com/wakatime/wakatime-cli/pkg/params.parseBoolOrRegexList&quot;,&quot;message&quot;:&quot;failed to compile regex pattern \&quot;(?i)[\&quot;, it will be ignored&quot;,&quot;version&quot;:&quot;2.3.0&quot;,&quot;os/arch&quot;:&quot;unset/unset&quot;}
{&quot;level&quot;:&quot;warn&quot;,&quot;now&quot;:&quot;2026-04-16T17:26:37Z&quot;,&quot;caller&quot;:&quot;params/params.go:1470&quot;,&quot;func&quot;:&quot;github.com/wakatime/wakatime-cli/pkg/params.parseBoolOrRegexList&quot;,&quot;message&quot;:&quot;failed to compile regex pattern \&quot;(?i)[\&quot;, it will be ignored&quot;,&quot;version&quot;:&quot;2.3.0&quot;,&quot;os/arch&quot;:&quot;unset/unset&quot;}
printf: warning: ignoring excess arguments, starting with &#x27;&gt;&amp;2&#x27;
--- FAIL: TestLoadParams_APIKey_FromVault_Err_Darwin (0.01s)
    params_test.go:2269:
        	Error Trace:	/nix/build/nix-11343-3187867855/source/pkg/params/params_test.go:2269
        	Error:      	Error message not equal:
        	            	expected: &quot;failed to read api key from vault: exit status 1&quot;
        	            	actual  : &quot;invalid api key format&quot;
        	Test:       	TestLoadParams_APIKey_FromVault_Err_Darwin
{&quot;level&quot;:&quot;warn&quot;,&quot;now&quot;:&quot;2026-04-16T17:26:37Z&quot;,&quot;caller&quot;:&quot;params/params.go:474&quot;,&quot;func&quot;:&quot;github.com/wakatime/wakatime-cli/pkg/params.loadBackoffParams&quot;,&quot;message&quot;:&quot;failed to parse backoff_at: parsing time \&quot;2021-08-30\&quot; as \&quot;2006-01-02T15:04:05Z07:00\&quot;: cannot parse \&quot;\&quot; as \&quot;T\&quot;&quot;,&quot;version&quot;:&quot;2.3.0&quot;,&quot;os/arch&quot;:&quot;unset/unset&quot;}
{&quot;level&quot;:&quot;warn&quot;,&quot;now&quot;:&quot;2026-04-16T17:26:37Z&quot;,&quot;caller&quot;:&quot;params/params.go:895&quot;,&quot;func&quot;:&quot;github.com/wakatime/wakatime-cli/pkg/params.LoadOfflineParams&quot;,&quot;message&quot;:&quot;argument --heartbeat-rate-limit-seconds must be zero or a positive integer number, got -1&quot;,&quot;version&quot;:&quot;2.3.0&quot;,&quot;os/arch&quot;:&quot;unset/unset&quot;}
{&quot;level&quot;:&quot;warn&quot;,&quot;now&quot;:&quot;2026-04-16T17:26:37Z&quot;,&quot;caller&quot;:&quot;params/params.go:926&quot;,&quot;func&quot;:&quot;github.com/wakatime/wakatime-cli/pkg/params.LoadOfflineParams&quot;,&quot;message&quot;:&quot;failed to parse heartbeats_last_sent_at: parsing time \&quot;2021-08-30\&quot; as \&quot;2006-01-02T15:04:05Z07:00\&quot;: cannot parse \&quot;\&quot; as \&quot;T\&quot;&quot;,&quot;version&quot;:&quot;2.3.0&quot;,&quot;os/arch&quot;:&quot;unset/unset&quot;}
{&quot;level&quot;:&quot;warn&quot;,&quot;now&quot;:&quot;2026-04-16T17:26:37Z&quot;,&quot;caller&quot;:&quot;params/params.go:910&quot;,&quot;func&quot;:&quot;github.com/wakatime/wakatime-cli/pkg/params.LoadOfflineParams&quot;,&quot;message&quot;:&quot;argument --sync-offline-activity must be zero or a positive integer number, got -1&quot;,&quot;version&quot;:&quot;2.3.0&quot;,&quot;os/arch&quot;:&quot;unset/unset&quot;}
FAIL
FAIL	github.com/wakatime/wakatime-cli/pkg/params	0.043s
FAIL</pre>
