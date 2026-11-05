From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zabbix80.{server-mysql,server-pgsql,proxy-mysql,proxy-pgsql,proxy-sqlite,agent,agent2,web,plugins.{ember-plus,mongodb,mssql,postgresql}}: Init at 8.0.0
Date: Thu, 05 Nov 2026 19:28:38 +0000
Message-ID: <583646.c6667236683@nixpkgs.nixlore.dev>
In-Reply-To: <583646@nixpkgs.nixlore.dev>
References: <583646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583646#issuecomment-6667236683
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583646`
Commit: `57203bae414f8d0413380b359508a46a326056bc`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- zabbix80.agent2

  ✅ 1 package built:

- zabbix80.agent

---

zabbix80.agent2
<pre>make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-57518-4283399398/zabbix-8.0.0/src/zabbix_agent/metrics&#x27;
make[3]: Entering directory &#x27;/nix/var/nix/builds/nix-57518-4283399398/zabbix-8.0.0/src/zabbix_agent&#x27;
make[3]: Nothing to be done for &#x27;all-am&#x27;.
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-57518-4283399398/zabbix-8.0.0/src/zabbix_agent&#x27;
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-57518-4283399398/zabbix-8.0.0/src/zabbix_agent&#x27;
Making all in go
make[2]: Entering directory &#x27;/nix/var/nix/builds/nix-57518-4283399398/zabbix-8.0.0/src/go&#x27;
CGO_CFLAGS=&quot;-I/nix/store/0568rp7whq8ysn4k2a7jranag23grgqn-openssl-3.5.9-dev/include -I/nix/store/v1iyvjaya0hd7pip22ia7m9y7hfkspql-pcre2-10.49-dev/include&quot; CGO_LDFLAGS=&quot;-L/nix/store/0568rp7whq8ysn4k2a7jranag23grgqn-openssl-3.5.9-dev/lib  		/nix/var/nix/builds/nix-57518-4283399398/zabbix-8.0.0/src/libs/zbxalgo/libzbxalgo.a 		/nix/var/nix/builds/nix-57518-4283399398/zabbix-8.0.0/src/libs/zbxcommon/libzbxcommon.a 		/nix/var/nix/builds/nix-57518-4283399398/zabbix-8.0.0/src/libs/zbxhash/libzbxhash.a 		/nix/var/nix/builds/nix-57518-4283399398/zabbix-8.0.0/src/libs/zbxjson/libzbxjson.a 		/nix/var/nix/builds/nix-57518-4283399398/zabbix-8.0.0/src/libs/zbxnix/libzbxnix.a 		/nix/var/nix/builds/nix-57518-4283399398/zabbix-8.0.0/src/libs/zbxregexp/libzbxregexp.a 		/nix/var/nix/builds/nix-57518-4283399398/zabbix-8.0.0/src/libs/zbxnum/libzbxnum.a 		/nix/var/nix/builds/nix-57518-4283399398/zabbix-8.0.0/src/libs/zbxstr/libzbxstr.a 		/nix/var/nix/builds/nix-57518-4283399398/zabbix-8.0.0/src/libs/zbxfile/libzbxfile.a 		/nix/var/nix/builds/nix-57518-4283399398/zabbix-8.0.0/src/libs/zbxparam/libzbxparam.a 		/nix/var/nix/builds/nix-57518-4283399398/zabbix-8.0.0/src/libs/zbxexpr/libzbxexpr.a 		/nix/var/nix/builds/nix-57518-4283399398/zabbix-8.0.0/src/libs/zbxtime/libzbxtime.a 		/nix/var/nix/builds/nix-57518-4283399398/zabbix-8.0.0/src/libs/zbxsysinfo/osx/libzbxagent2specsysinfo.a 		/nix/var/nix/builds/nix-57518-4283399398/zabbix-8.0.0/src/libs/zbxsysinfo/libzbxagent2sysinfo.a 		/nix/var/nix/builds/nix-57518-4283399398/zabbix-8.0.0/src/libs/zbxvariant/libzbxvariant.a 		/nix/var/nix/builds/nix-57518-4283399398/zabbix-8.0.0/src/zabbix_agent/logfiles/libzbxagent2logfiles.a 		-lpcre2-8 -lpthread -lm  -lresolv -liconv    -lssl -lcrypto &quot; \
	go build \
	-tags=&quot;pcre2&quot; \
	-ldflags=&quot;-X &#x27;golang.zabbix.com/agent2/pkg/version.compileDate=Jan 1 1970&#x27; -X golang.zabbix.com/agent2/pkg/version.compileTime=00:00:00 -X golang.zabbix.com/agent2/pkg/version.compileOs=darwin -X golang.zabbix.com/agent2/pkg/version.compileArch=arm64 -X main.confDefault=/nix/store/lsjj8n50bj5hgplivxnsp24lrfqxx8g2-zabbix-agent2-8.0.0/etc/zabbix_agent2.conf -X main.applicationName=zabbix_agent2&quot; \
	-o bin \
	golang.zabbix.com/agent2/cmd/zabbix_agent2
# golang.zabbix.com/agent2/plugins/external
plugins/external/plugin.go:458:18: undefined: cancelAccept
make[2]: *** [Makefile:639: bin/zabbix_agent2] Error 1
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-57518-4283399398/zabbix-8.0.0/src/go&#x27;
make[1]: *** [Makefile:517: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-57518-4283399398/zabbix-8.0.0/src&#x27;
make: *** [Makefile:570: all-recursive] Error 1</pre>
