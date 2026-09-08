From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qui: drop unused typescript_7 from qui-web nativeBuildInputs
Date: Tue, 08 Sep 2026 03:40:16 +0000
Message-ID: <561134.c5578776958@nixpkgs.nixlore.dev>
In-Reply-To: <561134@nixpkgs.nixlore.dev>
References: <561134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561134#issuecomment-5578776958
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561134`
Commit: `5695fff83ced6c670f25b822af50d36f1d79ad8e`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- qui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- qui

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- qui

---

qui
<pre>ok  	github.com/autobrr/qui/internal/api/handlers	1.417s
ok  	github.com/autobrr/qui/internal/api/middleware	0.286s
ok  	github.com/autobrr/qui/internal/api/sse	4.153s
ok  	github.com/autobrr/qui/internal/backups	1.938s
--- FAIL: TestEnsureCustomThemesDirCreatesDirectory (0.00s)
    config_test.go:206:
        	Error Trace:	/nix/var/nix/builds/nix-6571-1613703225/source/internal/config/config_test.go:206
        	Error:      	Received unexpected error:
        	            	failed to read config: read /tmp/TestEnsureCustomThemesDirCreatesDirectory1354453530/001/config.toml: bad file descriptor
        	Test:       	TestEnsureCustomThemesDirCreatesDirectory
{&quot;level&quot;:&quot;error&quot;,&quot;error&quot;:&quot;OIDC cannot be enabled when authentication is disabled&quot;,&quot;time&quot;:&quot;2026-09-08T03:27:03Z&quot;,&quot;message&quot;:&quot;auth-disabled config is invalid after reload; keeping previous valid auth-disabled settings&quot;}
{&quot;level&quot;:&quot;error&quot;,&quot;error&quot;:&quot;invalid corsAllowedOrigins entry \&quot;https://*.example.com\&quot;: wildcards are not allowed&quot;,&quot;time&quot;:&quot;2026-09-08T03:27:03Z&quot;,&quot;message&quot;:&quot;CORS config is invalid after reload; keeping previous valid corsAllowedOrigins&quot;}
{&quot;level&quot;:&quot;error&quot;,&quot;error&quot;:&quot;authDisabledAllowedCIDRs is required when authentication is disabled&quot;,&quot;time&quot;:&quot;2026-09-08T03:27:03Z&quot;,&quot;message&quot;:&quot;auth-disabled config is invalid after reload; keeping previous valid auth-disabled settings&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;time&quot;:&quot;2026-09-08T03:27:03Z&quot;,&quot;message&quot;:&quot;Created config directory: /tmp/TestWriteDefaultConfig_OwnerOnly4115297490/001&quot;}
{&quot;level&quot;:&quot;info&quot;,&quot;time&quot;:&quot;2026-09-08T03:27:03Z&quot;,&quot;message&quot;:&quot;Created default config file: /tmp/TestWriteDefaultConfig_OwnerOnly4115297490/001/config.toml&quot;}
{&quot;level&quot;:&quot;debug&quot;,&quot;time&quot;:&quot;2026-09-08T03:27:03Z&quot;,&quot;message&quot;:&quot;Created config directory: /tmp/TestWriteDefaultConfigCommentsOutLogKeys457383019/001&quot;}
{&quot;level&quot;:&quot;info&quot;,&quot;time&quot;:&quot;2026-09-08T03:27:03Z&quot;,&quot;message&quot;:&quot;Created default config file: /tmp/TestWriteDefaultConfigCommentsOutLogKeys457383019/001/config.toml&quot;}
FAIL
FAIL	github.com/autobrr/qui/internal/config	0.049s
FAIL</pre>
