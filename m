From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pulumi: 3.192.0 -> 3.253.0
Date: Wed, 01 Jul 2026 18:24:13 +0000
Message-ID: <536699.c4858891081@nixpkgs.nixlore.dev>
In-Reply-To: <536699@nixpkgs.nixlore.dev>
References: <536699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536699#issuecomment-4858891081
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8edbb88`](https://github.com/Defelo/nixpkgs-review-gha/commit/8edbb886bee84e2771f1a6de42bcc059e058fdcb))

Command: `nixpkgs-review pr 536699`
Commit: [`83958ccd44985586b009cadaf7377c8cf9242fda`](https://github.com/NixOS/nixpkgs/commit/83958ccd44985586b009cadaf7377c8cf9242fda) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/83958ccd44985586b009cadaf7377c8cf9242fda..pull/536699/head))
Merge: [`5ef91bba788ee2d9efed08849b6cab60742ca387`](https://github.com/NixOS/nixpkgs/commit/5ef91bba788ee2d9efed08849b6cab60742ca387)

Triggered by @Br1ght0ne (12615679)
Logs: https://github.com/Br1ght0ne/nixpkgs-review-gha/actions/runs/28536892191/attempts/1

---

Build failure logs
```
2026-07-01T18:06:37.2021451Z pulumi> Error: could not execute plugin /build/TestPluginRunCommand1717381224/001/pulumi-tool-testplugin (/build/TestPluginRunCommand1717381224/001/pulumi-tool-testplugin): plugin not found
2026-07-01T18:06:37.2022136Z pulumi> Usage:
2026-07-01T18:06:37.2022350Z pulumi>   run path|name[@version] [args]... [flags]
2026-07-01T18:06:37.2022588Z pulumi> 
2026-07-01T18:06:37.2022737Z pulumi> Flags:
2026-07-01T18:06:37.2023021Z pulumi>   -h, --help          help for run
2026-07-01T18:06:37.2023322Z pulumi>       --kind string   The plugin kind (default "tool")
2026-07-01T18:06:37.2030729Z pulumi> 
2026-07-01T18:06:37.2031050Z pulumi> --- FAIL: TestPluginRunCommand (0.00s)
2026-07-01T18:06:37.2031456Z pulumi>     plugin_run_test.go:158:
2026-07-01T18:06:37.2031837Z pulumi>                 Error Trace:    /build/pulumi/pkg/cmd/pulumi/plugin/plugin_run_test.go:158
2026-07-01T18:06:37.2032242Z pulumi>                 Error:          Received unexpected error:
2026-07-01T18:06:37.2032934Z pulumi>                                 could not execute plugin /build/TestPluginRunCommand1717381224/001/pulumi-tool-testplugin (/build/TestPluginRunCommand1717381224/001/pulumi-tool-testplugin): plugin not found
2026-07-01T18:06:37.2033615Z pulumi>                 Test:           TestPluginRunCommand
2026-07-01T18:06:37.2034471Z pulumi> Error: could not execute plugin /build/TestPluginRunCommandError4011128888/001/pulumi-tool-testplugin (/build/TestPluginRunCommandError4011128888/001/pulumi-tool-testplugin): plugin not found
2026-07-01T18:06:37.2035103Z pulumi> Usage:
2026-07-01T18:06:37.2035302Z pulumi>   run path|name[@version] [args]... [flags]
2026-07-01T18:06:37.2035532Z pulumi> 
2026-07-01T18:06:37.2035692Z pulumi> Flags:
2026-07-01T18:06:37.2035871Z pulumi>   -h, --help          help for run
2026-07-01T18:06:37.2036220Z pulumi>       --kind string   The plugin kind (default "tool")
2026-07-01T18:06:37.2036466Z pulumi> 
2026-07-01T18:06:37.2036651Z pulumi> --- FAIL: TestPluginRunCommandError (0.00s)
2026-07-01T18:06:37.2036892Z pulumi>     plugin_run_test.go:199:
2026-07-01T18:06:37.2037210Z pulumi>                 Error Trace:    /build/pulumi/pkg/cmd/pulumi/plugin/plugin_run_test.go:199
2026-07-01T18:06:37.2037554Z pulumi>                 Error:          Should be true
2026-07-01T18:06:37.2037824Z pulumi>                 Test:           TestPluginRunCommandError
2026-07-01T18:06:37.2038062Z pulumi> FAIL
2026-07-01T18:06:37.2038314Z pulumi> FAIL    github.com/pulumi/pulumi/pkg/v3/cmd/pulumi/plugin       0.901s
2026-07-01T18:06:37.2038607Z pulumi> FAIL
2026-07-01T18:06:40.5468248Z error: Cannot build '/nix/store/hy3hsm1q4kg3z5qg30xd14kczkn5m7aw-pulumi-3.248.0.drv'.
2026-07-01T18:06:40.5468663Z        Reason: builder failed with exit code 1.
2026-07-01T18:06:40.5468907Z        Output paths:
2026-07-01T18:06:40.5469176Z          /nix/store/rvjd0m76r75cikgjwrvy77k8cx70jd2h-pulumi-3.248.0
2026-07-01T18:06:40.5469452Z        Last 25 log lines:
2026-07-01T18:06:40.5469647Z        >   -h, --help          help for run
2026-07-01T18:06:40.5469912Z        >       --kind string   The plugin kind (default "tool")
2026-07-01T18:06:40.5470153Z        >
2026-07-01T18:06:40.5470523Z        > --- FAIL: TestPluginRunCommand (0.00s)
2026-07-01T18:06:40.5470754Z        >     plugin_run_test.go:158:
2026-07-01T18:06:40.5471057Z        >               Error Trace:    /build/pulumi/pkg/cmd/pulumi/plugin/plugin_run_test.go:158
2026-07-01T18:06:40.5471449Z        >              Error:          Received unexpected error:
2026-07-01T18:06:40.5472280Z        >                              could not execute plugin /build/TestPluginRunCommand1717381224/001/pulumi-tool-testplugin (/build/TestPluginRunCommand1717381224/001/pulumi-tool-testplugin): plugin not found
2026-07-01T18:06:40.5473253Z        >          Test:           TestPluginRunCommand
2026-07-01T18:06:40.5474184Z        > Error: could not execute plugin /build/TestPluginRunCommandError4011128888/001/pulumi-tool-testplugin (/build/TestPluginRunCommandError4011128888/001/pulumi-tool-testplugin): plugin not found
2026-07-01T18:06:40.5474807Z        > Usage:
2026-07-01T18:06:40.5474995Z        >   run path|name[@version] [args]... [flags]
2026-07-01T18:06:40.5475291Z        >
2026-07-01T18:06:40.5475513Z        > Flags:
2026-07-01T18:06:40.5475768Z        >   -h, --help          help for run
2026-07-01T18:06:40.5476105Z        >       --kind string   The plugin kind (default "tool")
2026-07-01T18:06:40.5476455Z        >
2026-07-01T18:06:40.5476635Z        > --- FAIL: TestPluginRunCommandError (0.00s)
2026-07-01T18:06:40.5476867Z        >     plugin_run_test.go:199:
2026-07-01T18:06:40.5477223Z        >                Error Trace:    /build/pulumi/pkg/cmd/pulumi/plugin/plugin_run_test.go:199
2026-07-01T18:06:40.5477692Z        >              Error:          Should be true
2026-07-01T18:06:40.5478080Z        >          Test:           TestPluginRunCommandError
2026-07-01T18:06:40.5478443Z        > FAIL
2026-07-01T18:06:40.5478818Z        > FAIL     github.com/pulumi/pulumi/pkg/v3/cmd/pulumi/plugin       0.901s
2026-07-01T18:06:40.5479139Z        > FAIL
2026-07-01T18:06:40.5479303Z        For full logs, run:
2026-07-01T18:06:40.5479576Z          nix log /nix/store/hy3hsm1q4kg3z5qg30xd14kczkn5m7aw-pulumi-3.248.0.drv
2026-07-01T18:06:40.5480001Z error: Cannot build '/nix/store/4wawhs5k9zji7i53lwjqd3jgl4xz76pl-review-shell.drv'.
2026-07-01T18:06:40.5480536Z        Reason: 1 dependency failed.
2026-07-01T18:06:40.5480753Z        Output paths:
2026-07-01T18:06:40.5481137Z          /nix/store/4x4zsqzrfclg1z5c8a878ny2cwzdqxc5-review-shell
2026-07-01T18:06:40.5630864Z error: Build failed due to failed dependency
2026-07-01T18:06:42.1622370Z 1 package failed to build:
2026-07-01T18:06:42.1622751Z pulumi
```
---
### `x86_64-linux`
:x: 1 package failed to build:

- pulumi
:white_check_mark: 16 packages built:

- pulumiPackages.pulumi-bun
- pulumiPackages.pulumi-go
- pulumiPackages.pulumi-nodejs
- pulumiPackages.pulumi-python
- python313Packages.pulumi
- python313Packages.pulumi-aws
- python313Packages.pulumi-aws-native
- python313Packages.pulumi-azure-native
- python313Packages.pulumi-command
- python313Packages.pulumi-hcloud
- python313Packages.pulumi-kubernetes
- python313Packages.pulumi-linode
- python313Packages.pulumi-random
- python313Packages.pulumiverse-talos
- python314Packages.pulumi
- python314Packages.pulumi-aws

---
### `aarch64-linux`
:x: 1 package failed to build:

- pulumi
:white_check_mark: 16 packages built:

- pulumiPackages.pulumi-bun
- pulumiPackages.pulumi-go
- pulumiPackages.pulumi-nodejs
- pulumiPackages.pulumi-python
- python313Packages.pulumi
- python313Packages.pulumi-aws
- python313Packages.pulumi-aws-native
- python313Packages.pulumi-azure-native
- python313Packages.pulumi-command
- python313Packages.pulumi-hcloud
- python313Packages.pulumi-kubernetes
- python313Packages.pulumi-linode
- python313Packages.pulumi-random
- python313Packages.pulumiverse-talos
- python314Packages.pulumi
- python314Packages.pulumi-aws

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 17 packages built:

- pulumi
- pulumiPackages.pulumi-bun
- pulumiPackages.pulumi-go
- pulumiPackages.pulumi-nodejs
- pulumiPackages.pulumi-python
- python313Packages.pulumi
- python313Packages.pulumi-aws
- python313Packages.pulumi-aws-native
- python313Packages.pulumi-azure-native
- python313Packages.pulumi-command
- python313Packages.pulumi-hcloud
- python313Packages.pulumi-kubernetes
- python313Packages.pulumi-linode
- python313Packages.pulumi-random
- python313Packages.pulumiverse-talos
- python314Packages.pulumi
- python314Packages.pulumi-aws
