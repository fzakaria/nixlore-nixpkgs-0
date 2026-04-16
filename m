From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl5Packages.libapreq2: fix build
Date: Thu, 16 Apr 2026 16:41:01 +0000
Message-ID: <510528.c4261795306@nixpkgs.nixlore.dev>
In-Reply-To: <510528@nixpkgs.nixlore.dev>
References: <510528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510528#issuecomment-4261795306
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510528`
Commit: [`d8c135e42d7e37dbd91793c8e7ce649b3d11a6c5`](https://github.com/NixOS/nixpkgs/commit/d8c135e42d7e37dbd91793c8e7ce649b3d11a6c5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d8c135e42d7e37dbd91793c8e7ce649b3d11a6c5..pull/510528/head))
Merge: [`17fbb9d2373a6f2eab7cf45b73ad76a79ff52dae`](https://github.com/NixOS/nixpkgs/commit/17fbb9d2373a6f2eab7cf45b73ad76a79ff52dae)

Logs: https://github.com/wishstudio/nixpkgs-review-gha/actions/runs/24500369523

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- perlPackages.libapreq2 (perl5Packages.libapreq2)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- perlPackages.libapreq2 (perl5Packages.libapreq2)

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- perlPackages.libapreq2 (perl5Packages.libapreq2)

---

Error logs: `x86_64-darwin`

perlPackages.libapreq2
<pre>writing...xs/APR/Request/Request.pod
mod APR::Request::CGI
mkdir xs/APR/Request/CGI
writing...xs/APR/Request/CGI/Makefile.PL
writing...xs/APR/Request/CGI/CGI.xs
writing...xs/APR/Request/CGI/CGI.pm
mod_pod xsbuilder/APR/Request/CGI/CGI.pod xsbuilder/APR/Request/CGI/CGI.pod 1
writing...xs/APR/Request/CGI/CGI.pod
mod APR::Request::Cookie
mkdir xs/APR/Request/Cookie
writing...xs/APR/Request/Cookie/Makefile.PL
writing...xs/APR/Request/Cookie/Cookie.xs
writing...xs/APR/Request/Cookie/Cookie.pm
mod_pod xsbuilder/APR/Request/Cookie/Cookie.pod xsbuilder/APR/Request/Cookie/Cookie.pod 1
writing...xs/APR/Request/Cookie/Cookie.pod
writing...xs/APR/Makefile.PL
writing...xs//Makefile.PL
[   info] generating script t/TEST
[  error] Can&#x27;t resolve host: &#x27;localhost&#x27; (check /etc/hosts)
[  error] Can&#x27;t resolve host: &#x27;localhost&#x27; (check /etc/hosts)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- perlPackages.libapreq2 (perl5Packages.libapreq2)

---

Error logs: `aarch64-darwin`

perlPackages.libapreq2
<pre>writing...xs/APR/Request/Request.pod
mod APR::Request::Error
mkdir xs/APR/Request/Error
writing...xs/APR/Request/Error/Makefile.PL
writing...xs/APR/Request/Error/Error.xs
writing...xs/APR/Request/Error/Error.pm
mod_pod xsbuilder/APR/Request/Error/Error.pod xsbuilder/APR/Request/Error/Error.pod 1
writing...xs/APR/Request/Error/Error.pod
mod APR::Request::Cookie
mkdir xs/APR/Request/Cookie
writing...xs/APR/Request/Cookie/Makefile.PL
writing...xs/APR/Request/Cookie/Cookie.xs
writing...xs/APR/Request/Cookie/Cookie.pm
mod_pod xsbuilder/APR/Request/Cookie/Cookie.pod xsbuilder/APR/Request/Cookie/Cookie.pod 1
writing...xs/APR/Request/Cookie/Cookie.pod
writing...xs/APR/Makefile.PL
writing...xs//Makefile.PL
[   info] generating script t/TEST
[  error] Can&#x27;t resolve host: &#x27;localhost&#x27; (check /etc/hosts)
[  error] Can&#x27;t resolve host: &#x27;localhost&#x27; (check /etc/hosts)</pre>
