From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goose-cli, goose-desktop: 1.47.0 -> 1.49.0
Date: Mon, 14 Sep 2026 11:15:57 +0000
Message-ID: <560858.c5663082174@nixpkgs.nixlore.dev>
In-Reply-To: <560858@nixpkgs.nixlore.dev>
References: <560858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560858#issuecomment-5663082174
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built and it failed with:

```
failures:

---- agents::agent::tests::tool_dispatch_records_gen_ai_span_attributes stdout ----

thread 'agents::agent::tests::tool_dispatch_records_gen_ai_span_attributes' (9998) panicked at crates/goose/src/agents/agent.rs:4382:26:
no entry found for key
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    agents::agent::tests::tool_dispatch_records_gen_ai_span_attributes

test result: FAILED. 2334 passed; 1 failed; 0 ignored; 0 measured; 7 filtered out; finished in 14.94s

error: test failed, to rerun pass `-p goose --lib`
```

Did it build for you? Are you on Darwin or Linux? (Me: Linux)
