From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dovecot (with Lua)
Date: Mon, 06 Jul 2026 15:29:49 +0000
Message-ID: <538988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538988
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

`nix-shell -p 'dovecot.override { withLua = true; }'`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Making all in auth
make[3]: Entering directory '/build/source/src/auth'
  CC       test_auth_cache-auth-cache.o
  CC       test_auth_cache-test-auth-cache.o
  CC       auth-main.o
  CC       auth-auth.o
  CC       auth-auth-cache.o
  CC       auth-auth-client-connection.o
  CC       auth-auth-master-connection.o
  CC       auth-auth-policy.o
  CC       auth-auth-penalty.o
  CC       auth-auth-request.o
  CC       auth-auth-request-fields.o
  CC       auth-auth-request-handler.o
  CC       auth-auth-sasl-mech-apop.o
  CC       auth-auth-request-var-expand.o
  CC       auth-auth-sasl-mech-dovecot-token.o
  CC       auth-auth-sasl-mech-oauth2.o
  CC       auth-auth-sasl.o
  CC       auth-auth-settings.o
  CC       auth-auth-fields.o
  CC       auth-auth-token.o
  CC       auth-auth-worker-connection.o
  CC       auth-auth-worker-server.o
  CC       auth-db-oauth2.o
  CC       auth-db-sql.o
  CC       auth-db-passwd-file.o
  CC       auth-passdb.o
  CC       auth-passdb-blocking.o
  CC       auth-passdb-bsdauth.o
  CC       auth-passdb-cache.o
  CC       auth-passdb-oauth2.o
  CC       auth-passdb-passwd.o
  CC       auth-passdb-passwd-file.o
  CC       auth-passdb-pam.o
  CC       auth-passdb-sql.o
  CC       auth-passdb-static.o
  CC       auth-userdb.o
  CC       auth-userdb-blocking.o
  CC       auth-userdb-passwd.o
  CC       auth-userdb-passwd-file.o
  CC       auth-userdb-prefetch.o
  CC       auth-userdb-static.o
  CC       auth-userdb-sql.o
  CC       auth-db-ldap.o
  CC       auth-db-ldap-sasl.o
  CC       auth-db-ldap-settings.o
  CC       auth-passdb-ldap.o
  CC       auth-userdb-ldap.o
  CC       auth-db-lua.o
  CC       auth-passdb-lua.o
make[3]: *** No rule to make target '-L/nix/store/a71l2mg5a2mf388mmrwbyn0cm921nagk-lua-5.3.6/lib', needed by 'auth'.  Stop.
make[3]: *** Waiting for unfinished jobs....
  CC       auth-userdb-lua.o
make[3]: Leaving directory '/build/source/src/auth'
make[2]: *** [Makefile:616: all-recursive] Error 1
make[2]: Leaving directory '/build/source/src'
make[1]: *** [Makefile:747: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:589: all] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.94, NixOS, 26.05 (Yarara), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-24.11, nixpkgs-26.05-small.tar.gz, unstable"`
 - nixpkgs: `/nix/store/nvr46iwjx38iysfpbp5g0jjx11qicviw-nixpkgs-26.05-small.tar.gz/nixpkgs`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/538988
