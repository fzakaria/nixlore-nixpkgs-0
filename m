From: "c4patino" <c4patino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpaw: fix darwin build
Date: Thu, 04 Sep 2025 19:06:15 +0000
Message-ID: <439784.c3255190642@nixpkgs.nixlore.dev>
In-Reply-To: <439784@nixpkgs.nixlore.dev>
References: <439784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439784#issuecomment-3255190642
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439784`
Commit: [`07409f7121f7f2fa94599a9e2723a8bed92a8f43`](https://github.com/NixOS/nixpkgs/commit/07409f7121f7f2fa94599a9e2723a8bed92a8f43) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/07409f7121f7f2fa94599a9e2723a8bed92a8f43..pull/439784/head))
Merge: [`e050b7936c94e773a81ad58e189c49730f466359`](https://github.com/NixOS/nixpkgs/commit/e050b7936c94e773a81ad58e189c49730f466359)

Logs: https://github.com/c4patino/nixpkgs-review-gha/actions/runs/17473944010

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.gpaw
- python312Packages.gpaw.dist
- python313Packages.gpaw
- python313Packages.gpaw.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.gpaw
- python312Packages.gpaw.dist
- python313Packages.gpaw
- python313Packages.gpaw.dist

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.gpaw
- python312Packages.gpaw.dist
- python313Packages.gpaw
- python313Packages.gpaw.dist

---

Error logs: `aarch64-darwin`

python312Packages.gpaw
<pre>ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.1/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/8ya4biffg6nhycvjcq5k65bds5ai1khg-tzdata-2025b/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.25-lib/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-39/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.1/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.50.2/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.1/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/8ya4biffg6nhycvjcq5k65bds5ai1khg-tzdata-2025b/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.25-lib/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib&#x27;
ld: unknown option: -rpath=/nix/store/m78pi726x8mgn144lnfj7bsjv20a4437-libxc-6.2.2/lib
clang: error: linker command failed with exit code 1 (use -v to see invocation)
error: command &#x27;/nix/store/0ax7a2z391qmdhsqfh5fgy96a4z5fnbs-openmpi-5.0.6-dev/bin/mpicc&#x27; failed with exit code 1</pre>
