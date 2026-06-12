From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: perlPackages.DBDCSV
Date: Fri, 12 Jun 2026 11:59:06 +0000
Message-ID: <531017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531017
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. `nix-build -A perlPackages.DBDCSV`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/331481609

### Relevant log output

```console
t/70_csv.t ................ 1/? DBD::CSV::db do failed: 
Execution ERROR: Using data files in /build/DBD-CSV-0.60/output256 is unsafe and not allowed.
Use f_dir or f_dir_search.
 at /nix/store/b03yz7k5h4r6dia0bqmahsg5ww4mf210-perl5.42.0-DBI-1.648/lib/perl5/site_perl/5.42.0/x86_64-linux-thread-multi/DBI/DBD/SqlEngine.pm line 1534.
 called from t/70_csv.t at 90.

 [for Statement "CREATE TABLE testad (id INTEGER NOT NULL, str CHAR (64), name CHAR (64))"] at t/70_csv.t line 90.

#   Failed test 'create table'
#   at t/70_csv.t line 90.

#   Failed test 'does exists'
#   at t/70_csv.t line 91.
DBD::CSV::db do failed: 
Execution ERROR: Using data files in /build/DBD-CSV-0.60/output256 is unsafe and not allowed.
Use f_dir or f_dir_search.
 at /nix/store/b03yz7k5h4r6dia0bqmahsg5ww4mf210-perl5.42.0-DBI-1.648/lib/perl5/site_perl/5.42.0/x86_64-linux-thread-multi/DBI/DBD/SqlEngine.pm line 1534.
 called from /nix/store/b03yz7k5h4r6dia0bqmahsg5ww4mf210-perl5.42.0-DBI-1.648/lib/perl5/site_perl/5.42.0/x86_64-linux-thread-multi/DBI.pm at 1630.

 [for Statement "drop table testad"] at t/70_csv.t line 93.

#   Failed test 'drop table'
#   at t/70_csv.t line 93.
# Looks like you failed 3 tests of 73.
t/70_csv.t ................ Dubious, test returned 3 (wstat 768, 0x300)
Failed 3/73 subtests
```

### Additional context

_No response_

### System metadata

hydra

### Notify maintainers

@stigtsp @marcusramberg 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/531017
