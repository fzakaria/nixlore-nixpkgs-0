From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superfile: 1.6.0 -> 1.6.1
Date: Sat, 28 Nov 2026 10:41:10 +0000
Message-ID: <591404.c7238055425@nixpkgs.nixlore.dev>
In-Reply-To: <591404@nixpkgs.nixlore.dev>
References: <591404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591404#issuecomment-7238055425
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  superfile> --- FAIL: TestFileDelete (1.05s)
  superfile>     --- FAIL: TestFileDelete/Move_to_trash (1.02s)
  superfile>         model_file_operations_test.go:314:
  superfile>              Error Trace:    /nix/build/nix-7721-2393041378/source/src/internal/model_file_operations_test.go:314
  superfile>              Error:          Condition never satisfied
  superfile>              Test:           TestFileDelete/Move_to_trash
  superfile>              Messages:       File never removed from original location
  superfile>         model_file_operations_test.go:322:
  superfile>              Error Trace:    /nix/build/nix-7721-2393041378/source/src/internal/model_file_operations_test.go:322
  superfile>              Error:          Not equal:
  superfile>                              expected: false
  superfile>                              actual  : true
  superfile>              Test:           TestFileDelete/Move_to_trash
  superfile>              Messages:       Existence in trash status should be expected only of not permanently deleted

```
