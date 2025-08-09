From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] github-runner: 2.326.0 -> 2.327.1
Date: Sat, 09 Aug 2025 20:27:39 +0000
Message-ID: <431455.c3172078675@nixpkgs.nixlore.dev>
In-Reply-To: <431455@nixpkgs.nixlore.dev>
References: <431455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431455#issuecomment-3172078675
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431455`
Commit: `1042f441a0bcae7495fcc22edc054dde018bc3ac`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- github-runner

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- github-runner

---

Error logs: `aarch64-linux`

github-runner
<pre>  Passed GitHub.Runner.Common.Tests.CommandSettingsL0.ValidateGoodCommandline [< 1 ms]
  Passed GitHub.Runner.Common.Tests.CommandSettingsL0.PromptsForToken [< 1 ms]
  Passed GitHub.Runner.Common.Tests.CommandSettingsL0.GetsFlagCommit [< 1 ms]
  Passed GitHub.Runner.Common.Tests.CommandSettingsL0.GetsCommandRun [< 1 ms]
[xUnit.net 00:00:10.55]   Finished:    Test
  Passed GitHub.Runner.Common.Tests.CommandSettingsL0.PassesUnattendedToReadBool [< 1 ms]
  Passed GitHub.Runner.Common.Tests.CommandSettingsL0.PromptsForRunnerName [< 1 ms]
  Passed GitHub.Runner.Common.Tests.CommandSettingsL0.PromptsForRunnerRegisterToken [< 1 ms]
  Passed GitHub.Runner.Common.Tests.CommandSettingsL0.GetsFlagVersion [< 1 ms]
  Passed GitHub.Runner.Common.Tests.CommandSettingsL0.PromptsForReplace [< 1 ms]
  Passed GitHub.Runner.Common.Tests.CommandSettingsL0.GetsFlagUnattendedFromEnvVar [< 1 ms]
  Passed GitHub.Runner.Common.Tests.CommandSettingsL0.GetsFlagHelp [< 1 ms]
  Passed GitHub.Runner.Common.Tests.CommandSettingsL0.PromptsForWork [< 1 ms]
  Passed GitHub.Runner.Common.Tests.CommandSettingsL0.PromptsWhenInvalid [< 1 ms]

Test Run Failed.
Total tests: 676
     Passed: 675
     Failed: 1
 Total time: 10.9728 Seconds</pre>
