From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2026.8.6 -> 2026.9.1
Date: Mon, 07 Sep 2026 12:00:02 +0000
Message-ID: <559539.c5570293518@nixpkgs.nixlore.dev>
In-Reply-To: <559539@nixpkgs.nixlore.dev>
References: <559539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559539#issuecomment-5570293518
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@esteve not sure, below looks like for some reason your pattern to skip the test is not matching and it still runs the test? or maybe it's something to do with the gha review action bug?
```
  mise> 
  mise> failures:
  mise> 
  mise> ---- sandbox::macos::tests::test_allow_read_executes_shell_without_reading_siblings stdout ----
  mise> 
  mise> thread 'sandbox::macos::tests::test_allow_read_executes_shell_without_reading_siblings' (316860) panicked at src/sandbox/macos.rs:210:18:
  mise> called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }
  mise> 
  mise> 
  mise> failures:
  mise>     sandbox::macos::tests::test_allow_read_executes_shell_without_reading_siblings

```
