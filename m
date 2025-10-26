From: "iofq" <iofq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jj-fzf: 0.33.0 -> 0.34.0
Date: Sun, 26 Oct 2025 19:26:08 +0000
Message-ID: <455933.c3448842795@nixpkgs.nixlore.dev>
In-Reply-To: <455933@nixpkgs.nixlore.dev>
References: <455933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455933#issuecomment-3448842795
X-GitHub-Login: iofq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# nixpkgs-review results

```

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/455933
--------- Report for 'x86_64-linux' ---------
2 packages built:
jj-fzf nixpkgs-manual
```

## logs
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/xxdicz6gw0dmgrrn8a96zgc466j32rja-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/06mqab84p97gvqlm6iflnk851j3231gv-jj-fzf-0.34.0
checking for references to /build/ in /nix/store/06mqab84p97gvqlm6iflnk851j3231gv-jj-fzf-0.34.0...
gzipping man pages under /nix/store/06mqab84p97gvqlm6iflnk851j3231gv-jj-fzf-0.34.0/share/man/
patching script interpreter paths in /nix/store/06mqab84p97gvqlm6iflnk851j3231gv-jj-fzf-0.34.0
/nix/store/06mqab84p97gvqlm6iflnk851j3231gv-jj-fzf-0.34.0/lib/bookmarks.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/bash"
/nix/store/06mqab84p97gvqlm6iflnk851j3231gv-jj-fzf-0.34.0/lib/draft.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/bash"
/nix/store/06mqab84p97gvqlm6iflnk851j3231gv-jj-fzf-0.34.0/lib/editor.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/bash"
/nix/store/06mqab84p97gvqlm6iflnk851j3231gv-jj-fzf-0.34.0/lib/evolog.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/bash"
/nix/store/06mqab84p97gvqlm6iflnk851j3231gv-jj-fzf-0.34.0/lib/exectool.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/bash"
/nix/store/06mqab84p97gvqlm6iflnk851j3231gv-jj-fzf-0.34.0/lib/gen-message.py: interpreter directive changed from "#!/usr/bin/env -S python3 -B" to "/nix/store/xs8scz9w9jp4hpqycx3n3bah5y07ymgj-coreutils-9.8/bin/env -S  -B"
/nix/store/06mqab84p97gvqlm6iflnk851j3231gv-jj-fzf-0.34.0/lib/oplog.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/bash"
/nix/store/06mqab84p97gvqlm6iflnk851j3231gv-jj-fzf-0.34.0/lib/popfile.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/bash"
/nix/store/06mqab84p97gvqlm6iflnk851j3231gv-jj-fzf-0.34.0/lib/preview.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/bash"
/nix/store/06mqab84p97gvqlm6iflnk851j3231gv-jj-fzf-0.34.0/lib/rebase.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/bash"
/nix/store/06mqab84p97gvqlm6iflnk851j3231gv-jj-fzf-0.34.0/lib/reparent.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/bash"
/nix/store/06mqab84p97gvqlm6iflnk851j3231gv-jj-fzf-0.34.0/preflight.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/bash"
/nix/store/06mqab84p97gvqlm6iflnk851j3231gv-jj-fzf-0.34.0/sfx.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/bash"
/nix/store/06mqab84p97gvqlm6iflnk851j3231gv-jj-fzf-0.34.0/version.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/bash"
stripping (with command strip and flags -S -p) in  /nix/store/06mqab84p97gvqlm6iflnk851j3231gv-jj-fzf-0.34.0/lib /nix/store/06mqab84p97gvqlm6iflnk851j3231gv-jj-fzf-0.34.0/bin
rewriting symlink /nix/store/06mqab84p97gvqlm6iflnk851j3231gv-jj-fzf-0.34.0/bin/jj-fzf to be relative to /nix/store/06mqab84p97gvqlm6iflnk851j3231gv-jj-fzf-0.34.0
```
