From: "fraggerfox" <fraggerfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] annot: init at 0.19.0
Date: Sat, 08 Aug 2026 10:56:12 +0000
Message-ID: <520338.c5225793015@nixpkgs.nixlore.dev>
In-Reply-To: <520338@nixpkgs.nixlore.dev>
References: <520338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520338#issuecomment-5225793015
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now fails in the jj compile
> 
> ```
> jujutsu>         PASS [   4.072s] jj-cli::runner test_workspaces::test_workspaces_add_at_operation
> jujutsu>         PASS [   3.176s] jj-cli::runner test_workspaces::test_workspaces_add_workspace_from_subdir
> jujutsu>         PASS [   3.846s] jj-cli::runner test_workspaces::test_workspaces_add_second_and_third_workspace
> jujutsu>         PASS [   3.634s] jj-cli::runner test_workspaces::test_workspaces_add_workspace_at_revision
> jujutsu>         PASS [   3.831s] jj-cli::runner test_workspaces::test_workspaces_add_with_message
> jujutsu>         PASS [   3.296s] jj-cli::runner test_workspaces::test_workspaces_add_workspace_in_current_workspace
> jujutsu>         PASS [   3.107s] jj-cli::runner test_workspaces::test_workspaces_conflicting_edits
> jujutsu>         PASS [   3.198s] jj-cli::runner test_workspaces::test_workspaces_add_workspace_multiple_revisions
> jujutsu>         PASS [   9.629s] jj-cli::runner test_util_command::test_install_man_pages
> jujutsu> ------------
> jujutsu>      Summary [ 285.734s] 1357/3314 tests run: 1356 passed (37 slow), 1 failed, 1 skipped
> jujutsu>         FAIL [   5.494s] jj-cli::runner test_working_copy::test_submodule_ignored
> jujutsu> warning: 1957/3314 tests were not run due to test failure (run with --no-fail-fast to run all tests, or run with --max-fail)
> ```
> 
> Is this kind of a known problem or is my machine just too slow?

I ran the test under a Mac M1 Pro with 32 GB of RAM. What machine configuration are you running it under?
