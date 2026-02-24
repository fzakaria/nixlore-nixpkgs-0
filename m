From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Tue, 24 Feb 2026 03:55:55 +0000
Message-ID: <491124.c3948795433@nixpkgs.nixlore.dev>
In-Reply-To: <491124@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#issuecomment-3948795433
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/peteonrails/voxtype/blob/a7bde400235084a6a73ca623d43dd44f9564297d/src/output/post_process.rs#L233-L239 test fails with -

```

---- output::post_process::tests::test_whitespace_trimming stdout ----

thread 'output::post_process::tests::test_whitespace_trimming' (4719) panicked at src/output/post_process.rs:238:9:

assertion left == right failed

left: "ignored"

right: "hello"

note: run with RUST_BACKTRACE=1 environment variable to display a backtrace

failures:

output::post_process::tests::test_whitespace_trimming
```
