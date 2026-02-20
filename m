From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.argostranslate: modernize, update, and enable tests
Date: Fri, 20 Feb 2026 07:05:28 +0000
Message-ID: <491472.c3932082363@nixpkgs.nixlore.dev>
In-Reply-To: <491472@nixpkgs.nixlore.dev>
References: <491472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491472#issuecomment-3932082363
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 491472`
Commit: `b6e7be5c6c238ea84a68c29c0e0175027e3895ad`

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist

---

Error logs: `aarch64-darwin`

python313Packages.argostranslate
<pre>INTERNALERROR&gt;   File &quot;/nix/var/nix/builds/nix-43212-3508115082/source/argostranslate/sbd.py&quot;, line 24, in &lt;module&gt;
INTERNALERROR&gt;     _cached_spacy_path: str | None = cache_spacy()
INTERNALERROR&gt;                                      ~~~~~~~~~~~^^
INTERNALERROR&gt;   File &quot;/nix/var/nix/builds/nix-43212-3508115082/source/argostranslate/networking.py&quot;, line 96, in cache_spacy
INTERNALERROR&gt;     spacy_download(&quot;xx_sent_ud_sm&quot;)
INTERNALERROR&gt;     ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/gzrnj8ln092akp9bvxmzr0d9gb6d8nmn-python3.13-spacy-3.8.11/lib/python3.13/site-packages/spacy/cli/download.py&quot;, line 92, in download
INTERNALERROR&gt;     download_model(filename, pip_args, custom_url)
INTERNALERROR&gt;     ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/gzrnj8ln092akp9bvxmzr0d9gb6d8nmn-python3.13-spacy-3.8.11/lib/python3.13/site-packages/spacy/cli/download.py&quot;, line 180, in download_model
INTERNALERROR&gt;     run_command(cmd)
INTERNALERROR&gt;     ~~~~~~~~~~~^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/gzrnj8ln092akp9bvxmzr0d9gb6d8nmn-python3.13-spacy-3.8.11/lib/python3.13/site-packages/spacy/util.py&quot;, line 1093, in run_command
INTERNALERROR&gt;     sys.exit(ret.returncode)
INTERNALERROR&gt;     ~~~~~~~~^^^^^^^^^^^^^^^^
INTERNALERROR&gt; SystemExit: 1
mainloop: caught unexpected SystemExit!

============================= 2 warnings in 3.00s ==============================
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>
