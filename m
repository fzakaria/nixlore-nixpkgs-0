From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calligraplan: 3.3.0 -> 4.0.1
Date: Thu, 05 Feb 2026 14:04:43 +0000
Message-ID: <487169.c3853879434@nixpkgs.nixlore.dev>
In-Reply-To: <487169@nixpkgs.nixlore.dev>
References: <487169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487169#issuecomment-3853879434
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 487169`
Commit: [`67d13e13fa15ce0716e8898fbbc88835fdedbe23`](https://github.com/NixOS/nixpkgs/commit/67d13e13fa15ce0716e8898fbbc88835fdedbe23) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67d13e13fa15ce0716e8898fbbc88835fdedbe23..pull/487169/head))
Merge: [`b58a2d07d81b70d85a837f62ff6d02c606b13086`](https://github.com/NixOS/nixpkgs/commit/b58a2d07d81b70d85a837f62ff6d02c606b13086)

Logs: https://github.com/Bot-wxt1221/nixpkgs-review-gha/actions/runs/21713590461

---
### `x86_64-linux`

  :x: 1 package failed to build:

- calligraplan

---

Error logs: `x86_64-linux`

calligraplan
<pre>-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
--
-- Build Calligra Plan 4.0.1 (Stable) with cmake version: 4.1.2, required version: 3.16
--
CMake Error at CMakeLists.txt:98 (find_package):
  Could not find a configuration file for package &quot;ECM&quot; that is compatible
  with requested version &quot;6.3.0&quot;.

  The following configuration files were considered but not accepted:

    /nix/store/f58f3rxlz5jcgpb0sll6vkphhw3z5pgj-extra-cmake-modules-5.116.0/share/ECM/cmake/ECMConfig.cmake, version: 5.116.0

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- calligraplan

---

Error logs: `aarch64-linux`

calligraplan
<pre>-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/2l6z5aiys7mpsacdm1ikiafijr30g2fg-gcc-wrapper-15.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
--
-- Build Calligra Plan 4.0.1 (Stable) with cmake version: 4.1.2, required version: 3.16
--
CMake Error at CMakeLists.txt:98 (find_package):
  Could not find a configuration file for package &quot;ECM&quot; that is compatible
  with requested version &quot;6.3.0&quot;.

  The following configuration files were considered but not accepted:

    /nix/store/r91ipfnmzyggp0lr367s9pw58qda2vmy-extra-cmake-modules-5.116.0/share/ECM/cmake/ECMConfig.cmake, version: 5.116.0

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- calligraplan

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- calligraplan
