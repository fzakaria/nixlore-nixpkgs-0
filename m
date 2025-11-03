From: "fooness" <fooness@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/config/i18n: unsupported locales detected: "C"
Date: Mon, 03 Nov 2025 11:36:49 +0000
Message-ID: <458078.c3480082057@nixpkgs.nixlore.dev>
In-Reply-To: <458078@nixpkgs.nixlore.dev>
References: <458078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458078#issuecomment-3480082057
X-GitHub-Login: fooness
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but is it in the locale list?

`locale -a`
```
C
C.utf8
en_US.utf8
POSIX
```

In the list the error message is showing me? No.

But how can that be, we’re talking about `C`/`POSIX`; that should be available, like, everywhere and anywhere, or not?

```
[…]
Running phase: buildPhase
C.UTF-8/UTF-8 \
aa_DJ.UTF-8/UTF-8 \
[…]
byn_ER/UTF-8 \
ca_AD.UTF-8/UTF-8 \
ca_AD/ISO-8859-15 \
ca_ES.UTF-8/UTF-8 \
ca_ES/ISO-8859-1 \
ca_ES@euro/ISO-8859-15 \
ca_ES@valencia/UTF-8 \
ca_FR.UTF-8/UTF-8 \
ca_FR/ISO-8859-15 \
ca_IT.UTF-8/UTF-8 \
ca_IT/ISO-8859-15 \
ce_RU/UTF-8 \
chr_US/UTF-8 \
ckb_IQ/UTF-8 \
cmn_TW/UTF-8 \
crh_RU/UTF-8 \
crh_UA/UTF-8 \
cs_CZ.UTF-8/UTF-8 \
cs_CZ/ISO-8859-2 \
csb_PL/UTF-8 \
cv_RU/UTF-8 \
cy_GB.UTF-8/UTF-8 \
cy_GB/ISO-8859-14 \
da_DK.UTF-8/UTF-8 \
[…]
zu_ZA/ISO-8859-1 \
Error: unsupported locales detected:
C/UTF-8 \
You should choose from the list above the error.
[…]
```
