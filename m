From: "exil0867" <exil0867@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: antigravity-fhs
Date: Sat, 21 Feb 2026 00:12:04 +0000
Message-ID: <492621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492621
X-GitHub-Login: exil0867
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

- Have the package on unstable
- Build
- Observe the dependency failure

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
building the system configuration...
error: Cannot build '/nix/store/ndg8llr9140p4dycs75w9w91bxyiibxi-Antigravity.tar.gz.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/3nmfcwyr18aid6s3zblz1c37cnkiji26-Antigravity.tar.gz
       Last 18 log lines:
       > structuredAttrs is enabled
       >
       > trying https://edgedl.me.gvt1.com/edgedl/release2/j0qc3/antigravity/stable/1.16.5-6703236727046144/linux-x64/Antigravity.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0   0     0   0     0     0     0  --:--:--  0:00:15 --:--:--     0
       > curl: (35) TLS connect error: error:0A000126:SSL routines::unexpected eof while reading
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0     0   0     0   0     0     0     0  --:--:--  0:00:15 --:--:--     0
       > curl: (35) TLS connect error: error:0A000126:SSL routines::unexpected eof while reading
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0   0     0   0     0     0     0  --:--:--  0:00:15 --:--:--     0
       > curl: (35) TLS connect error: error:0A000126:SSL routines::unexpected eof while reading
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0     0   0     0   0     0     0     0  --:--:--  0:00:15 --:--:--     0
       > curl: (35) TLS connect error: error:0A000126:SSL routines::unexpected eof while reading
       > error: cannot download Antigravity.tar.gz from any mirror
       For full logs, run:
         nix log /nix/store/ndg8llr9140p4dycs75w9w91bxyiibxi-Antigravity.tar.gz.drv
error: Cannot build '/nix/store/rrwbwmlf0cm7zzm3f2q4g77nfga3nc7k-antigravity-1.16.5.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ckhn4w4xc1d6ln4ddg73khs0qw5lrdq9-antigravity-1.16.5
error: Cannot build '/nix/store/5n83x5dgqn7b38yyqns77l2frjmfi6ag-antigravity-1.16.5.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wwyxgh91kg5lf7fbh1qz3akj77sfxwr0-antigravity-1.16.5
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8, NixOS, 26.05 (Yarara), 26.05.20260204.00c21e4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/ih9vmk2a3mrk6vhmibqzji6kjc6parzp-source`
```

### Notify maintainers


---
@xiaoxiangmoe @Zaczero
**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/492621
