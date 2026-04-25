From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grype: 0.108.0 -> 0.111.1
Date: Sat, 25 Apr 2026 10:18:38 +0000
Message-ID: <513130.r4175423871@nixpkgs.nixlore.dev>
In-Reply-To: <513130@nixpkgs.nixlore.dev>
References: <513130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513130#pullrequestreview-4175423871
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-review` complains

```bash
[...]
warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
error: Cannot build '/nix/store/jzxhsn8i2wm0gabcaph5vdlphl888qvj-grype-0.111.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/i7m8z5yg4l6clgxqd9f6v0dsy4b6dn7w-grype-0.111.1
       Last 25 log lines:
       > ok   github.com/anchore/grype/grype/db/internal/provider/unmarshal/nvd       0.005s
       > ok       github.com/anchore/grype/grype/db/internal/sqlite       0.005s
       > go: downloading github.com/google/shlex v0.0.0-20191202100458-e7afc7fbc510
       > ok    github.com/anchore/grype/grype/db/internal/tarutil      0.920s
       > ok       github.com/anchore/grype/grype/db/internal/versionutil  0.003s
       > ok       github.com/anchore/grype/grype/db/processors    0.025s
       > ok       github.com/anchore/grype/grype/db/provider      0.021s
       > go: downloading github.com/go-test/deep v1.1.1
       > go: downloading github.com/umisama/go-cpe v0.0.0-20190323060751-cdd6c3c28a23
       > ok   github.com/anchore/grype/grype/db/v5/build      0.019s
       > ok       github.com/anchore/grype/grype/db/v5/build/transformers/github  0.032s
       > ok       github.com/anchore/grype/grype/db/v5/build/transformers/msrc    0.022s
       > ok       github.com/anchore/grype/grype/db/v5/build/transformers/nvd     0.035s
       > ok       github.com/anchore/grype/grype/db/v5/build/transformers/os      0.033s
       > ok       github.com/anchore/grype/grype/db/v5/differ     0.030s
       > --- FAIL: Test_defaultHTTPClientHasCert (0.01s)
       >     --- FAIL: Test_defaultHTTPClientHasCert/should_use_single_custom_cert (0.01s)
       >         curator_test.go:137: Generating Key/Cert Fixture
       >         curator_test.go:165: out: ./generate-x509-cert-pair.sh
       >         curator_test.go:165: err: make: ./generate-x509-cert-pair.sh: No such file or directory
       >         curator_test.go:165: err: make: *** [Makefile:25: server.crt] Error 127
       >         curator_test.go:181: failed to generate fixture: rc=2
```
