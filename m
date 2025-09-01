From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.php-cs-fixer: 3.73.1 -> 3.86.0
Date: Mon, 01 Sep 2025 11:44:30 +0000
Message-ID: <439124.c3242052807@nixpkgs.nixlore.dev>
In-Reply-To: <439124@nixpkgs.nixlore.dev>
References: <439124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439124#issuecomment-3242052807
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439124`
Commit: [`336f3271855bebfcb921e872175cf3a9a4e91224`](https://github.com/NixOS/nixpkgs/commit/336f3271855bebfcb921e872175cf3a9a4e91224) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/336f3271855bebfcb921e872175cf3a9a4e91224..pull/439124/head))
Merge: [`7195cdb0956ef7d4b64cf02db76e326904be0d71`](https://github.com/NixOS/nixpkgs/commit/7195cdb0956ef7d4b64cf02db76e326904be0d71)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/17376361903

---
### `x86_64-linux`

  :x: 1 package failed to build:

- php81Packages.php-cs-fixer

  :white_check_mark: 3 packages built:

- php82Packages.php-cs-fixer
- php83Packages.php-cs-fixer
- php84Packages.php-cs-fixer

---

Error logs: `x86_64-linux`

php81Packages.php-cs-fixer
<pre>checking for references to /build/ in /nix/store/kjjdv5n8w9j95k5866n7mkb905l392kw-php-cs-fixer-3.86.0...
patching script interpreter paths in /nix/store/kjjdv5n8w9j95k5866n7mkb905l392kw-php-cs-fixer-3.86.0
/nix/store/kjjdv5n8w9j95k5866n7mkb905l392kw-php-cs-fixer-3.86.0/share/php/php-cs-fixer/php-cs-fixer: interpreter directive changed from &quot;#!/usr/bin/env php&quot; to &quot;/nix/store/ian83ga0vagyaq1348ypp9i15gy9yn11-php-with-extensions-8.1.33/bin/php&quot;
/nix/store/kjjdv5n8w9j95k5866n7mkb905l392kw-php-cs-fixer-3.86.0/share/php/php-cs-fixer/vendor/fidry/cpu-core-counter/bin/diagnose.php: interpreter directive changed from &quot;#!/usr/bin/env php&quot; to &quot;/nix/store/ian83ga0vagyaq1348ypp9i15gy9yn11-php-with-extensions-8.1.33/bin/php&quot;
/nix/store/kjjdv5n8w9j95k5866n7mkb905l392kw-php-cs-fixer-3.86.0/share/php/php-cs-fixer/vendor/fidry/cpu-core-counter/bin/execute.php: interpreter directive changed from &quot;#!/usr/bin/env php&quot; to &quot;/nix/store/ian83ga0vagyaq1348ypp9i15gy9yn11-php-with-extensions-8.1.33/bin/php&quot;
/nix/store/kjjdv5n8w9j95k5866n7mkb905l392kw-php-cs-fixer-3.86.0/share/php/php-cs-fixer/vendor/fidry/cpu-core-counter/bin/trace.php: interpreter directive changed from &quot;#!/usr/bin/env php&quot; to &quot;/nix/store/ian83ga0vagyaq1348ypp9i15gy9yn11-php-with-extensions-8.1.33/bin/php&quot;
rewriting symlink /nix/store/kjjdv5n8w9j95k5866n7mkb905l392kw-php-cs-fixer-3.86.0/bin/php-cs-fixer to be relative to /nix/store/kjjdv5n8w9j95k5866n7mkb905l392kw-php-cs-fixer-3.86.0
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 3.86.0 in the output of the command /nix/store/kjjdv5n8w9j95k5866n7mkb905l392kw-php-cs-fixer-3.86.0/bin/php-cs-fixer --version

Fatal error: Uncaught RuntimeException: Composer detected issues in your platform: Your Composer dependencies require a PHP version &quot;&gt;= 8.2.0&quot;. You are running 8.1.33. in {{storeDir}}/share/php/php-cs-fixer/vendor/composer/platform_check.php:22
Stack trace:
#0 {{storeDir}}/share/php/php-cs-fixer/vendor/composer/autoload_real.php(25): require()
#1 {{storeDir}}/share/php/php-cs-fixer/vendor/autoload.php(22): ComposerAutoloaderInit15260b2971e763e6e3373cac310ce6e9::getLoader()
#2 {{storeDir}}/share/php/php-cs-fixer/php-cs-fixer(98): require_once(&#x27;/nix/store/kjjd...&#x27;)
#3 {{storeDir}}/share/php/php-cs-fixer/php-cs-fixer(100): {closure}()
#4 {main}
  thrown in {{storeDir}}/share/php/php-cs-fixer/vendor/composer/platform_check.php on line 22</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- php81Packages.php-cs-fixer

  :white_check_mark: 3 packages built:

- php82Packages.php-cs-fixer
- php83Packages.php-cs-fixer
- php84Packages.php-cs-fixer

---

Error logs: `aarch64-linux`

php81Packages.php-cs-fixer
<pre>checking for references to /build/ in /nix/store/mz164p32wbl91g2bbidkbkfdvd9f83hq-php-cs-fixer-3.86.0...
patching script interpreter paths in /nix/store/mz164p32wbl91g2bbidkbkfdvd9f83hq-php-cs-fixer-3.86.0
/nix/store/mz164p32wbl91g2bbidkbkfdvd9f83hq-php-cs-fixer-3.86.0/share/php/php-cs-fixer/php-cs-fixer: interpreter directive changed from &quot;#!/usr/bin/env php&quot; to &quot;/nix/store/izqzvnvqvnhd30505ia02yasjb6ahyvj-php-with-extensions-8.1.33/bin/php&quot;
/nix/store/mz164p32wbl91g2bbidkbkfdvd9f83hq-php-cs-fixer-3.86.0/share/php/php-cs-fixer/vendor/fidry/cpu-core-counter/bin/diagnose.php: interpreter directive changed from &quot;#!/usr/bin/env php&quot; to &quot;/nix/store/izqzvnvqvnhd30505ia02yasjb6ahyvj-php-with-extensions-8.1.33/bin/php&quot;
/nix/store/mz164p32wbl91g2bbidkbkfdvd9f83hq-php-cs-fixer-3.86.0/share/php/php-cs-fixer/vendor/fidry/cpu-core-counter/bin/execute.php: interpreter directive changed from &quot;#!/usr/bin/env php&quot; to &quot;/nix/store/izqzvnvqvnhd30505ia02yasjb6ahyvj-php-with-extensions-8.1.33/bin/php&quot;
/nix/store/mz164p32wbl91g2bbidkbkfdvd9f83hq-php-cs-fixer-3.86.0/share/php/php-cs-fixer/vendor/fidry/cpu-core-counter/bin/trace.php: interpreter directive changed from &quot;#!/usr/bin/env php&quot; to &quot;/nix/store/izqzvnvqvnhd30505ia02yasjb6ahyvj-php-with-extensions-8.1.33/bin/php&quot;
rewriting symlink /nix/store/mz164p32wbl91g2bbidkbkfdvd9f83hq-php-cs-fixer-3.86.0/bin/php-cs-fixer to be relative to /nix/store/mz164p32wbl91g2bbidkbkfdvd9f83hq-php-cs-fixer-3.86.0
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 3.86.0 in the output of the command /nix/store/mz164p32wbl91g2bbidkbkfdvd9f83hq-php-cs-fixer-3.86.0/bin/php-cs-fixer --version

Fatal error: Uncaught RuntimeException: Composer detected issues in your platform: Your Composer dependencies require a PHP version &quot;&gt;= 8.2.0&quot;. You are running 8.1.33. in {{storeDir}}/share/php/php-cs-fixer/vendor/composer/platform_check.php:22
Stack trace:
#0 {{storeDir}}/share/php/php-cs-fixer/vendor/composer/autoload_real.php(25): require()
#1 {{storeDir}}/share/php/php-cs-fixer/vendor/autoload.php(22): ComposerAutoloaderInit15260b2971e763e6e3373cac310ce6e9::getLoader()
#2 {{storeDir}}/share/php/php-cs-fixer/php-cs-fixer(98): require_once(&#x27;/nix/store/mz16...&#x27;)
#3 {{storeDir}}/share/php/php-cs-fixer/php-cs-fixer(100): {closure}()
#4 {main}
  thrown in {{storeDir}}/share/php/php-cs-fixer/vendor/composer/platform_check.php on line 22</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- php81Packages.php-cs-fixer

  :white_check_mark: 3 packages built:

- php82Packages.php-cs-fixer
- php83Packages.php-cs-fixer
- php84Packages.php-cs-fixer

---

Error logs: `x86_64-darwin`

php81Packages.php-cs-fixer
<pre>checking for references to /nix/build/nix-build-php-cs-fixer-3.86.0.drv-7247-1466161140/ in /nix/store/g01j1scx56h7px43dzkzlngwvy6659w7-php-cs-fixer-3.86.0...
patching script interpreter paths in /nix/store/g01j1scx56h7px43dzkzlngwvy6659w7-php-cs-fixer-3.86.0
/nix/store/g01j1scx56h7px43dzkzlngwvy6659w7-php-cs-fixer-3.86.0/share/php/php-cs-fixer/php-cs-fixer: interpreter directive changed from &quot;#!/usr/bin/env php&quot; to &quot;/nix/store/m9gkliwsqv71j1bwnkgv8yp084f7r79q-php-with-extensions-8.1.33/bin/php&quot;
/nix/store/g01j1scx56h7px43dzkzlngwvy6659w7-php-cs-fixer-3.86.0/share/php/php-cs-fixer/vendor/fidry/cpu-core-counter/bin/execute.php: interpreter directive changed from &quot;#!/usr/bin/env php&quot; to &quot;/nix/store/m9gkliwsqv71j1bwnkgv8yp084f7r79q-php-with-extensions-8.1.33/bin/php&quot;
/nix/store/g01j1scx56h7px43dzkzlngwvy6659w7-php-cs-fixer-3.86.0/share/php/php-cs-fixer/vendor/fidry/cpu-core-counter/bin/trace.php: interpreter directive changed from &quot;#!/usr/bin/env php&quot; to &quot;/nix/store/m9gkliwsqv71j1bwnkgv8yp084f7r79q-php-with-extensions-8.1.33/bin/php&quot;
/nix/store/g01j1scx56h7px43dzkzlngwvy6659w7-php-cs-fixer-3.86.0/share/php/php-cs-fixer/vendor/fidry/cpu-core-counter/bin/diagnose.php: interpreter directive changed from &quot;#!/usr/bin/env php&quot; to &quot;/nix/store/m9gkliwsqv71j1bwnkgv8yp084f7r79q-php-with-extensions-8.1.33/bin/php&quot;
rewriting symlink /nix/store/g01j1scx56h7px43dzkzlngwvy6659w7-php-cs-fixer-3.86.0/bin/php-cs-fixer to be relative to /nix/store/g01j1scx56h7px43dzkzlngwvy6659w7-php-cs-fixer-3.86.0
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 3.86.0 in the output of the command /nix/store/g01j1scx56h7px43dzkzlngwvy6659w7-php-cs-fixer-3.86.0/bin/php-cs-fixer --version

Fatal error: Uncaught RuntimeException: Composer detected issues in your platform: Your Composer dependencies require a PHP version &quot;&gt;= 8.2.0&quot;. You are running 8.1.33. in {{storeDir}}/share/php/php-cs-fixer/vendor/composer/platform_check.php:22
Stack trace:
#0 {{storeDir}}/share/php/php-cs-fixer/vendor/composer/autoload_real.php(25): require()
#1 {{storeDir}}/share/php/php-cs-fixer/vendor/autoload.php(22): ComposerAutoloaderInit15260b2971e763e6e3373cac310ce6e9::getLoader()
#2 {{storeDir}}/share/php/php-cs-fixer/php-cs-fixer(98): require_once(&#x27;/nix/store/g01j...&#x27;)
#3 {{storeDir}}/share/php/php-cs-fixer/php-cs-fixer(100): {closure}()
#4 {main}
  thrown in {{storeDir}}/share/php/php-cs-fixer/vendor/composer/platform_check.php on line 22</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- php81Packages.php-cs-fixer

  :white_check_mark: 3 packages built:

- php82Packages.php-cs-fixer
- php83Packages.php-cs-fixer
- php84Packages.php-cs-fixer

---

Error logs: `aarch64-darwin`

php81Packages.php-cs-fixer
<pre>checking for references to /nix/build/nix-build-php-cs-fixer-3.86.0.drv-5869-3458669700/ in /nix/store/f64b8b8q8xrn0yq4453yjbz3v5nzkp8a-php-cs-fixer-3.86.0...
patching script interpreter paths in /nix/store/f64b8b8q8xrn0yq4453yjbz3v5nzkp8a-php-cs-fixer-3.86.0
/nix/store/f64b8b8q8xrn0yq4453yjbz3v5nzkp8a-php-cs-fixer-3.86.0/share/php/php-cs-fixer/php-cs-fixer: interpreter directive changed from &quot;#!/usr/bin/env php&quot; to &quot;/nix/store/y4m1ryb6mlycvgia39clv6v1dr8x8y98-php-with-extensions-8.1.33/bin/php&quot;
/nix/store/f64b8b8q8xrn0yq4453yjbz3v5nzkp8a-php-cs-fixer-3.86.0/share/php/php-cs-fixer/vendor/fidry/cpu-core-counter/bin/execute.php: interpreter directive changed from &quot;#!/usr/bin/env php&quot; to &quot;/nix/store/y4m1ryb6mlycvgia39clv6v1dr8x8y98-php-with-extensions-8.1.33/bin/php&quot;
/nix/store/f64b8b8q8xrn0yq4453yjbz3v5nzkp8a-php-cs-fixer-3.86.0/share/php/php-cs-fixer/vendor/fidry/cpu-core-counter/bin/trace.php: interpreter directive changed from &quot;#!/usr/bin/env php&quot; to &quot;/nix/store/y4m1ryb6mlycvgia39clv6v1dr8x8y98-php-with-extensions-8.1.33/bin/php&quot;
/nix/store/f64b8b8q8xrn0yq4453yjbz3v5nzkp8a-php-cs-fixer-3.86.0/share/php/php-cs-fixer/vendor/fidry/cpu-core-counter/bin/diagnose.php: interpreter directive changed from &quot;#!/usr/bin/env php&quot; to &quot;/nix/store/y4m1ryb6mlycvgia39clv6v1dr8x8y98-php-with-extensions-8.1.33/bin/php&quot;
rewriting symlink /nix/store/f64b8b8q8xrn0yq4453yjbz3v5nzkp8a-php-cs-fixer-3.86.0/bin/php-cs-fixer to be relative to /nix/store/f64b8b8q8xrn0yq4453yjbz3v5nzkp8a-php-cs-fixer-3.86.0
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 3.86.0 in the output of the command /nix/store/f64b8b8q8xrn0yq4453yjbz3v5nzkp8a-php-cs-fixer-3.86.0/bin/php-cs-fixer --version

Fatal error: Uncaught RuntimeException: Composer detected issues in your platform: Your Composer dependencies require a PHP version &quot;&gt;= 8.2.0&quot;. You are running 8.1.33. in {{storeDir}}/share/php/php-cs-fixer/vendor/composer/platform_check.php:22
Stack trace:
#0 {{storeDir}}/share/php/php-cs-fixer/vendor/composer/autoload_real.php(25): require()
#1 {{storeDir}}/share/php/php-cs-fixer/vendor/autoload.php(22): ComposerAutoloaderInit15260b2971e763e6e3373cac310ce6e9::getLoader()
#2 {{storeDir}}/share/php/php-cs-fixer/php-cs-fixer(98): require_once(&#x27;/nix/store/f64b...&#x27;)
#3 {{storeDir}}/share/php/php-cs-fixer/php-cs-fixer(100): {closure}()
#4 {main}
  thrown in {{storeDir}}/share/php/php-cs-fixer/vendor/composer/platform_check.php on line 22</pre>
