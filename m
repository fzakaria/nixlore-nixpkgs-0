From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scaleway-cli: 2.54.0 -> 2.56.0
Date: Sun, 24 May 2026 06:57:03 +0000
Message-ID: <521971.r4351936325@nixpkgs.nixlore.dev>
In-Reply-To: <521971@nixpkgs.nixlore.dev>
References: <521971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521971#pullrequestreview-4351936325
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on `x86_64` and works well ✔️ 

I urge merging this PR as current unstable is broken, it fails with:

```sh
--- FAIL: TestMarshal (0.00s)
    --- FAIL: TestMarshal/structWithMapsInSection (0.00s)
        marshal_test.go:155:
                Error Trace:    /build/source/core/human/marshal_test.go:91
                Error:          Not equal:
                                expected: "String              This is a string\nInt                 42\nBool                true\nStrings>
                                actual  : "String              This is a string\nInt                 42\nBool                true\nStrings>

                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -5,3 +5,3 @@
                                 Strings.1           s2
                                -Time                35 years ago
                                +Time                36 years ago
                                 Struct.String       -
                Test:           TestMarshal/structWithMapsInSection
FAIL
FAIL    github.com/scaleway/scaleway-cli/v2/core/human  0.003s
FAIL
```

Reviewed-by: woile <woile@users.noreply.github.com>
