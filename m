From: "n0emis" <n0emis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] net-snmp: 5.9.4 -> 5.9.5.2
Date: Tue, 13 Jan 2026 16:19:38 +0000
Message-ID: <478678.c3745225192@nixpkgs.nixlore.dev>
In-Reply-To: <478678@nixpkgs.nixlore.dev>
References: <478678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478678#issuecomment-3745225192
X-GitHub-Login: n0emis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately one test does not complete successfully:
```
RUNNING /build/net-snmp-5.9.5.2/testing/fulltests/default/T065agentextend_simple
not ok 1 - found 0 copies of 'STRING: hello_world' in output (/tmp/snmp-test-T065agentextend_simple-48812/output-simple_run48812-1); expected 1
# Outputfile: /tmp/snmp-test-T065agentextend_simple-48812/output-simple_run48812-1
not ok 2 - found 0 copies of 'STRING: hello_world' in output (/tmp/snmp-test-T065agentextend_simple-48812/output-simple_run48812-2); expected 1
# Outputfile: /tmp/snmp-test-T065agentextend_simple-48812/output-simple_run48812-2
not ok 3 - found 0 copies of 'STRING: hello_world' in output (/tmp/snmp-test-T065agentextend_simple-48812/output-simple_run48812-3); expected 1
# Outputfile: /tmp/snmp-test-T065agentextend_simple-48812/output-simple_run48812-3
ok 4 - found 1 copies of 'INTEGER: 1' in output (/tmp/snmp-test-T065agentextend_simple-48812/output-simple_run48812-4)
not ok 5 - found 0 copies of 'INTEGER: 0' in output (/tmp/snmp-test-T065agentextend_simple-48812/output-simple_run48812-5); expected 1
# Outputfile: /tmp/snmp-test-T065agentextend_simple-48812/output-simple_run48812-5
ok 6 - got to FINISHED
```
```
Failed tests:
/build/net-snmp-5.9.5.2/testing/fulltests/default/T065agentextend_simple

Summary: 87 / 88 succeeded.
make[1]: *** [Makefile:158: test] Error 1
make[1]: Leaving directory '/build/net-snmp-5.9.5.2/testing'
make: *** [Makefile:280: test] Error 2
```
