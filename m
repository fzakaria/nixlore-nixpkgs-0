From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faac: 1.31.1 -> 1.50
Date: Wed, 27 May 2026 01:19:21 +0000
Message-ID: <524576.c4550408469@nixpkgs.nixlore.dev>
In-Reply-To: <524576@nixpkgs.nixlore.dev>
References: <524576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524576#issuecomment-4550408469
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 524576`
Commit: `fbd82fe63ae61c34c792083c9d73534adc2062df`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- cinelerra

  :white_check_mark: 2 packages built:

- darkice
- faac

---

Error logs: `x86_64-linux`

cinelerra
<pre>Running phase: configurePhase
autopoint: File m4/gettext.m4 has been locally modified.
autopoint: File m4/iconv.m4 has been locally modified.
autopoint: File m4/lib-ld.m4 has been locally modified.
autopoint: File m4/lib-link.m4 has been locally modified.
autopoint: File m4/lib-prefix.m4 has been locally modified.
autopoint: File m4/nls.m4 has been locally modified.
autopoint: File m4/po.m4 has been locally modified.
autopoint: File m4/progtest.m4 has been locally modified.
autopoint: File po/Makevars.template has been locally modified.
autopoint: File po/Rules-quot has been locally modified.
autopoint: File po/boldquot.sed has been locally modified.
autopoint: File po/en@boldquot.header has been locally modified.
autopoint: File po/en@quot.header has been locally modified.
autopoint: File po/quot.sed has been locally modified.
autopoint: *** Some files have been locally modified. Not overwriting them because --force has not been specified. For your convenience, you find the local modifications in the file &#x27;/build/ar8uVEmR/gt9JL5bP/autopoint.diff&#x27;.
autopoint: *** Stop.
autoreconf: error: autopoint failed with exit status: 1
You should add the contents of &#x27;/nix/store/bhggdmmgkb48bcz1nbqb28r71nbl8fq4-intltool-0.51.0/share/aclocal/intltool.m4&#x27; to &#x27;aclocal.m4&#x27;.
sed: can&#x27;t read ./configure: No such file or directory</pre>
