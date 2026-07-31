From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xyce: support aarch64-linux, aarch64-darwin
Date: Fri, 31 Jul 2026 14:53:42 +0000
Message-ID: <478061.c5144225028@nixpkgs.nixlore.dev>
In-Reply-To: <478061@nixpkgs.nixlore.dev>
References: <478061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478061#issuecomment-5144225028
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still flaky when run standalone...

```
    $TEST_ROOT/TestScripts/run_xyce_regression \
      "$EXECSTRING" \
      --output="$(pwd)/Xyce_Test" \
      --xyce_test="$TEST_ROOT" \
      --onetest="Certification_Tests/BUG_397/diode.cir" \
      --resultfile="$(pwd)/diode_test_results" || (cat $(pwd)/diode_test_results && exit 1)
```

I'll run it a few times and see what the issue is. If I can't figure it out I'm done
