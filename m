From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sigtools: disable failing test
Date: Tue, 03 Mar 2026 16:08:46 +0000
Message-ID: <496247.c3992055533@nixpkgs.nixlore.dev>
In-Reply-To: <496247@nixpkgs.nixlore.dev>
References: <496247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496247#issuecomment-3992055533
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#496247](https://github.com/NixOS/nixpkgs/pull/496247)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496247`
Commit: [`1e5eda87c4f54c0dce2fd73ad88c17c426e1c2df`](https://github.com/NixOS/nixpkgs/commit/1e5eda87c4f54c0dce2fd73ad88c17c426e1c2df) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e5eda87c4f54c0dce2fd73ad88c17c426e1c2df..pull/496247/head))
Merge: [`c4bdc1676e6356c3cfc45e32d360ba7cafa68f42`](https://github.com/NixOS/nixpkgs/commit/c4bdc1676e6356c3cfc45e32d360ba7cafa68f42)

Logs: https://github.com/mana-byte/nixpkgs-review-gha/actions/runs/22631436033

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- zerobin
- zerobin.dist

  :x: 6 packages failed to build:

- conkeyscan
- conkeyscan.dist
- python313Packages.clize
- python313Packages.clize.dist
- python314Packages.clize
- python314Packages.clize.dist

  :white_check_mark: 4 packages built:

- python313Packages.sigtools
- python313Packages.sigtools.dist
- python314Packages.sigtools
- python314Packages.sigtools.dist

---

Error logs: `x86_64-linux`

python313Packages.clize
<pre>+  &#x27;argparse.ArgumentParser in Docutils 2.0 or later.&#x27;,
+  &#x27;  To get default settings, use frontend.get_default_settings().&#x27;,
+  &#x27;  return &#x27;
+  &#x27;_docutils_frontend_module.OptionParser(components=(Parser,)).get_default_values()&#x27;,
+  &#x27;/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/optparse.py:1000: &#x27;
+  &#x27;DeprecationWarning: The frontend.Option class will be removed in Docutils &#x27;
+  &#x27;2.0 or later.&#x27;,
+  &#x27;  option = self.option_class(*args, **kwargs)&#x27;,
- [&#x27;func:4: (WARNING/2) Inline interpreted text or phrase reference start-string &#x27;
? ^

+  &#x27;func:4: (WARNING/2) Inline interpreted text or phrase reference start-string &#x27;
? ^

   &#x27;without end-string.&#x27;]

----------------------------------------------------------------------
Ran 601 tests in 1.338s

FAILED (failures=4)</pre>

python314Packages.clize
<pre>+  &#x27;argparse.ArgumentParser in Docutils 2.0 or later.&#x27;,
+  &#x27;  To get default settings, use frontend.get_default_settings().&#x27;,
+  &#x27;  return &#x27;
+  &#x27;_docutils_frontend_module.OptionParser(components=(Parser,)).get_default_values()&#x27;,
+  &#x27;/nix/store/8gnchv834z56s561v3sx2h0ra1a2xn46-python3-3.14.3/lib/python3.14/optparse.py:990: &#x27;
+  &#x27;DeprecationWarning: The frontend.Option class will be removed in Docutils &#x27;
+  &#x27;2.0 or later.&#x27;,
+  &#x27;  option = self.option_class(*args, **kwargs)&#x27;,
- [&#x27;func:4: (WARNING/2) Inline interpreted text or phrase reference start-string &#x27;
? ^

+  &#x27;func:4: (WARNING/2) Inline interpreted text or phrase reference start-string &#x27;
? ^

   &#x27;without end-string.&#x27;]

----------------------------------------------------------------------
Ran 601 tests in 1.248s

FAILED (failures=4, errors=1)</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- zerobin
- zerobin.dist

  :x: 6 packages failed to build:

- conkeyscan
- conkeyscan.dist
- python313Packages.clize
- python313Packages.clize.dist
- python314Packages.clize
- python314Packages.clize.dist

  :white_check_mark: 4 packages built:

- python313Packages.sigtools
- python313Packages.sigtools.dist
- python314Packages.sigtools
- python314Packages.sigtools.dist

---

Error logs: `aarch64-linux`

python313Packages.clize
<pre>+  &#x27;argparse.ArgumentParser in Docutils 2.0 or later.&#x27;,
+  &#x27;  To get default settings, use frontend.get_default_settings().&#x27;,
+  &#x27;  return &#x27;
+  &#x27;_docutils_frontend_module.OptionParser(components=(Parser,)).get_default_values()&#x27;,
+  &#x27;/nix/store/jbxc3f1gbnnx5wwhby9z56w95k44n0sw-python3-3.13.12/lib/python3.13/optparse.py:1000: &#x27;
+  &#x27;DeprecationWarning: The frontend.Option class will be removed in Docutils &#x27;
+  &#x27;2.0 or later.&#x27;,
+  &#x27;  option = self.option_class(*args, **kwargs)&#x27;,
- [&#x27;func:4: (WARNING/2) Inline interpreted text or phrase reference start-string &#x27;
? ^

+  &#x27;func:4: (WARNING/2) Inline interpreted text or phrase reference start-string &#x27;
? ^

   &#x27;without end-string.&#x27;]

----------------------------------------------------------------------
Ran 601 tests in 0.937s

FAILED (failures=4)</pre>

python314Packages.clize
<pre>+  &#x27;argparse.ArgumentParser in Docutils 2.0 or later.&#x27;,
+  &#x27;  To get default settings, use frontend.get_default_settings().&#x27;,
+  &#x27;  return &#x27;
+  &#x27;_docutils_frontend_module.OptionParser(components=(Parser,)).get_default_values()&#x27;,
+  &#x27;/nix/store/qq0qwcldmiylcy4c0a0xilqwmbkmjd3y-python3-3.14.3/lib/python3.14/optparse.py:990: &#x27;
+  &#x27;DeprecationWarning: The frontend.Option class will be removed in Docutils &#x27;
+  &#x27;2.0 or later.&#x27;,
+  &#x27;  option = self.option_class(*args, **kwargs)&#x27;,
- [&#x27;func:4: (WARNING/2) Inline interpreted text or phrase reference start-string &#x27;
? ^

+  &#x27;func:4: (WARNING/2) Inline interpreted text or phrase reference start-string &#x27;
? ^

   &#x27;without end-string.&#x27;]

----------------------------------------------------------------------
Ran 601 tests in 0.977s

FAILED (failures=4, errors=1)</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages marked as broken and skipped:

- zerobin
- zerobin.dist

  :x: 6 packages failed to build:

- conkeyscan
- conkeyscan.dist
- python313Packages.clize
- python313Packages.clize.dist
- python314Packages.clize
- python314Packages.clize.dist

  :white_check_mark: 4 packages built:

- python313Packages.sigtools
- python313Packages.sigtools.dist
- python314Packages.sigtools
- python314Packages.sigtools.dist

---

Error logs: `x86_64-darwin`

python313Packages.clize
<pre>+  &#x27;subclass of argparse.ArgumentParser in Docutils 2.0 or later.&#x27;,
+  &#x27;  To get default settings, use frontend.get_default_settings().&#x27;,
+  &#x27;  return &#x27;
+  &#x27;_docutils_frontend_module.OptionParser(components=(Parser,)).get_default_values()&#x27;,
+  &#x27;/nix/store/6lx7vd1lf0dsx5prsc915h0ibr1i7mci-python3-3.13.12/lib/python3.13/optparse.py:1000: &#x27;
+  &#x27;DeprecationWarning: The frontend.Option class will be removed in Docutils &#x27;
+  &#x27;2.0 or later.&#x27;,
+  &#x27;  option = self.option_class(*args, **kwargs)&#x27;,
- [&#x27;func:4: (WARNING/2) Inline interpreted text or phrase reference start-string &#x27;
? ^

+  &#x27;func:4: (WARNING/2) Inline interpreted text or phrase reference start-string &#x27;
? ^

   &#x27;without end-string.&#x27;]

----------------------------------------------------------------------
Ran 601 tests in 1.117s

FAILED (failures=4)</pre>

python314Packages.clize
<pre>+  &#x27;subclass of argparse.ArgumentParser in Docutils 2.0 or later.&#x27;,
+  &#x27;  To get default settings, use frontend.get_default_settings().&#x27;,
+  &#x27;  return &#x27;
+  &#x27;_docutils_frontend_module.OptionParser(components=(Parser,)).get_default_values()&#x27;,
+  &#x27;/nix/store/axbfzmxga1ka88m9fvn960nybc48i9h5-python3-3.14.3/lib/python3.14/optparse.py:990: &#x27;
+  &#x27;DeprecationWarning: The frontend.Option class will be removed in Docutils &#x27;
+  &#x27;2.0 or later.&#x27;,
+  &#x27;  option = self.option_class(*args, **kwargs)&#x27;,
- [&#x27;func:4: (WARNING/2) Inline interpreted text or phrase reference start-string &#x27;
? ^

+  &#x27;func:4: (WARNING/2) Inline interpreted text or phrase reference start-string &#x27;
? ^

   &#x27;without end-string.&#x27;]

----------------------------------------------------------------------
Ran 601 tests in 1.176s

FAILED (failures=4, errors=1)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages marked as broken and skipped:

- zerobin
- zerobin.dist

  :x: 6 packages failed to build:

- conkeyscan
- conkeyscan.dist
- python313Packages.clize
- python313Packages.clize.dist
- python314Packages.clize
- python314Packages.clize.dist

  :white_check_mark: 4 packages built:

- python313Packages.sigtools
- python313Packages.sigtools.dist
- python314Packages.sigtools
- python314Packages.sigtools.dist

---

Error logs: `aarch64-darwin`

python313Packages.clize
<pre>+  &#x27;subclass of argparse.ArgumentParser in Docutils 2.0 or later.&#x27;,
+  &#x27;  To get default settings, use frontend.get_default_settings().&#x27;,
+  &#x27;  return &#x27;
+  &#x27;_docutils_frontend_module.OptionParser(components=(Parser,)).get_default_values()&#x27;,
+  &#x27;/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/lib/python3.13/optparse.py:1000: &#x27;
+  &#x27;DeprecationWarning: The frontend.Option class will be removed in Docutils &#x27;
+  &#x27;2.0 or later.&#x27;,
+  &#x27;  option = self.option_class(*args, **kwargs)&#x27;,
- [&#x27;func:4: (WARNING/2) Inline interpreted text or phrase reference start-string &#x27;
? ^

+  &#x27;func:4: (WARNING/2) Inline interpreted text or phrase reference start-string &#x27;
? ^

   &#x27;without end-string.&#x27;]

----------------------------------------------------------------------
Ran 601 tests in 0.919s

FAILED (failures=4)</pre>

python314Packages.clize
<pre>+  &#x27;subclass of argparse.ArgumentParser in Docutils 2.0 or later.&#x27;,
+  &#x27;  To get default settings, use frontend.get_default_settings().&#x27;,
+  &#x27;  return &#x27;
+  &#x27;_docutils_frontend_module.OptionParser(components=(Parser,)).get_default_values()&#x27;,
+  &#x27;/nix/store/gzycj9hwfmvm8qvh41lf8afmcdxnriig-python3-3.14.3/lib/python3.14/optparse.py:990: &#x27;
+  &#x27;DeprecationWarning: The frontend.Option class will be removed in Docutils &#x27;
+  &#x27;2.0 or later.&#x27;,
+  &#x27;  option = self.option_class(*args, **kwargs)&#x27;,
- [&#x27;func:4: (WARNING/2) Inline interpreted text or phrase reference start-string &#x27;
? ^

+  &#x27;func:4: (WARNING/2) Inline interpreted text or phrase reference start-string &#x27;
? ^

   &#x27;without end-string.&#x27;]

----------------------------------------------------------------------
Ran 601 tests in 0.989s

FAILED (failures=4, errors=1)</pre>
