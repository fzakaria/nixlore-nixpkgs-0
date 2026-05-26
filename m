From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] j2cli: drop
Date: Tue, 26 May 2026 17:05:07 +0000
Message-ID: <523688.c4546611289@nixpkgs.nixlore.dev>
In-Reply-To: <523688@nixpkgs.nixlore.dev>
References: <523688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523688#issuecomment-4546611289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please advise what to do here, I could not get it to work:

```
 ➜ nix log /nix/store/prv18d2an0vg6wrsy26n13365kv6lflb-yadm-3.5.0.drv
https://cache.nixos.org/jdr4q5pd4vk38p7dn4f0zzdlzy3xf5lv.narinfo
structuredAttrs is enabled
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/4299hka30qcfmm0rafxvvi11cq2y5zaa-yadm-unresholved-3.5.0
source root is yadm-unresholved-3.5.0
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: installPhase
@nix {"action":"setPhase","phase":"installPhase"}
Running phase: fixupPhase
@nix {"action":"setPhase","phase":"fixupPhase"}
^_^_^_^_^_[resholve context] : invoking resholve with PWD=/nix/store/jdr4q5pd4vk38p7dn4f0zzdlzy3xf5lv-yadm-3.5.0
^_^_^_^_^_[resholve context] RESHOLVE_LORE=/nix/store/72r477p4pm444fcyby024xy710iz7vvz-more-binlore
^_^_^_^_^_[resholve context] RESHOLVE_EXECER='cannot:j2 cannot:/nix/store/kh2y7z50q4p2vdkr09gbv174141kdvi0-esh-0.1.1/bin/esh cannot:/nix/store/bcnisk3ydfgv26v2gw3zlky24g00yww2-git-2.54.0/bin/git cannot:/nix/store/wx7vk8babxkgy813r70yc67vcwnmagbx-gnupg-2.4.9/bin/gpg'
^_^_^_^_^_[resholve context] RESHOLVE_FAKE=external:cygpath
^_^_^_^_^_[resholve context] RESHOLVE_FIX='$AWK_PROGRAM:awk $ESH_PROGRAM:esh $GIT_PROGRAM:git $GPG_PROGRAM:gpg $J2CLI_PROGRAM: $OPENSSL_PROGRAM:openssl'
^_^_^_^_^_[resholve context] RESHOLVE_INPUTS=/nix/store/cgjr3kj3hs7ngznyws5qfg16c8scpys0-bash-interactive-5.3p9/bin:/nix/store/9ypz3flqsrl5xl495mm8h645gadjsxi1-coreutils-9.11/bin:/nix/store/bcnisk3ydfgv26v2gw3zlky24g00yww2-git-2.54.0/bin:/nix/store/wx7vk8babxkgy813r70yc67vcwnmagbx-gnupg-2.4.9/bin:/nix/store/zyrxhd7nwmkcs11m144jagxcmddw2i41-openssl-3.6.2-bin/bin:/nix/store/wp1cshqv98i8abs8rcx91s54igqgll0f-gawk-5.4.0/bin:/nix/store/kh2y7z50q4p2vdkr09gbv174141kdvi0-esh-0.1.1/bin:/nix/store/55nbxpjrgrrsplq739z1z8n05h16cgsq-gnutar-1.35/bin
^_^_^_^_^_[resholve context] RESHOLVE_INTERPRETER=/nix/store/cgjr3kj3hs7ngznyws5qfg16c8scpys0-bash-interactive-5.3p9/bin/sh
^_^_^_^_^_[resholve context] RESHOLVE_KEEP=' $ENVTPL_PROGRAM    $LSB_RELEASE_PROGRAM  $SHELL $YADM_COMMAND $hook_command $log $processor exec:'\''$YADM_BOOTSTRAP'\'''
^_^_^_^_^_[resholve context] /nix/store/dj3mqxkap5dy0gzwzd68dlmq67ppyx1m-resholve-0.10.7/bin/resholve --overwrite bin/yadm
      "$J2CLI_PROGRAM" "$input"
      ^
/nix/store/jdr4q5pd4vk38p7dn4f0zzdlzy3xf5lv-yadm-3.5.0/bin/yadm:508: Can't resolve dynamic command
```
