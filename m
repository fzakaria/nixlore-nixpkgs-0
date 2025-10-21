From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksh93: init at 1.0.10
Date: Tue, 21 Oct 2025 15:02:00 +0000
Message-ID: <453889.c3427147335@nixpkgs.nixlore.dev>
In-Reply-To: <453889@nixpkgs.nixlore.dev>
References: <453889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453889#issuecomment-3427147335
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453889`
Commit: [`7d61d36c273fde26140d5f221a907a68325d924d`](https://github.com/NixOS/nixpkgs/commit/7d61d36c273fde26140d5f221a907a68325d924d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d61d36c273fde26140d5f221a907a68325d924d..pull/453889/head))
Merge: [`e842aa0c6cfa40d86d710c8612c1c6ccd3b3ca7b`](https://github.com/NixOS/nixpkgs/commit/e842aa0c6cfa40d86d710c8612c1c6ccd3b3ca7b)

Logs: https://github.com/jasonxue1/nixpkgs-review-gha/actions/runs/18686869777

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ksh93

---

Error logs: `x86_64-darwin`

ksh93
<pre>iiiiinstall: executing: mkdir -p /nix/store/zfj5m8dlzc78gcpph9adk2lzgmd08l8y-ksh93-1.0.10/lib /nix/store/zfj5m8dlzc78gcpph9adk2lzgmd08l8y-ksh93-1.0.10/share/man/man3 /nix/store/zfj5m8dlzc78gcpph9adk2lzgmd08l8y-ksh93-1.0.10/include
iiiiinstall: executing: cp -PR dyn/lib/libast.6.0.dylib /nix/store/zfj5m8dlzc78gcpph9adk2lzgmd08l8y-ksh93-1.0.10/lib/
iiiiinstall: executing: cp -PR dyn/lib/libast.6.dylib /nix/store/zfj5m8dlzc78gcpph9adk2lzgmd08l8y-ksh93-1.0.10/lib/
iiiiinstall: executing: cp -PR dyn/lib/libast.dylib /nix/store/zfj5m8dlzc78gcpph9adk2lzgmd08l8y-ksh93-1.0.10/lib/
iiiiinstall: executing: cp -PR dyn/lib/libcmd.2.0.dylib /nix/store/zfj5m8dlzc78gcpph9adk2lzgmd08l8y-ksh93-1.0.10/lib/
iiiiinstall: executing: cp -PR dyn/lib/libcmd.2.dylib /nix/store/zfj5m8dlzc78gcpph9adk2lzgmd08l8y-ksh93-1.0.10/lib/
iiiiinstall: executing: cp -PR dyn/lib/libcmd.dylib /nix/store/zfj5m8dlzc78gcpph9adk2lzgmd08l8y-ksh93-1.0.10/lib/
iiiiinstall: executing: cp -PR dyn/lib/libdll.2.0.dylib /nix/store/zfj5m8dlzc78gcpph9adk2lzgmd08l8y-ksh93-1.0.10/lib/
iiiiinstall: executing: cp -PR dyn/lib/libdll.2.dylib /nix/store/zfj5m8dlzc78gcpph9adk2lzgmd08l8y-ksh93-1.0.10/lib/
iiiiinstall: executing: cp -PR dyn/lib/libdll.dylib /nix/store/zfj5m8dlzc78gcpph9adk2lzgmd08l8y-ksh93-1.0.10/lib/
iiiiinstall: executing: cp -PR dyn/lib/libshell.2.0.dylib /nix/store/zfj5m8dlzc78gcpph9adk2lzgmd08l8y-ksh93-1.0.10/lib/
iiiiinstall: executing: cp -PR dyn/lib/libshell.2.dylib /nix/store/zfj5m8dlzc78gcpph9adk2lzgmd08l8y-ksh93-1.0.10/lib/
iiiiinstall: executing: cp -PR dyn/lib/libshell.dylib /nix/store/zfj5m8dlzc78gcpph9adk2lzgmd08l8y-ksh93-1.0.10/lib/
iiiiinstall: executing: cp -R include/ast /nix/store/zfj5m8dlzc78gcpph9adk2lzgmd08l8y-ksh93-1.0.10/include/
install: writing into /nix/store/zfj5m8dlzc78gcpph9adk2lzgmd08l8y-ksh93-1.0.10/share/man/man3: LIBAST.3ast aso.3ast ast.3ast cdt.3ast chr.3ast compat.3ast error.3ast find.3ast fmt.3ast fmtls.3ast ftwalk.3ast getcwd.3ast hash.3ast iblocks.3ast int.3ast ip6.3ast magic.3ast mem.3ast mime.3ast modecanon.3ast nval.3ast optget.3ast path.3ast proc.3ast re.3ast regex.3ast setenviron.3ast sfio.3ast shell.3ast sig.3ast spawnveg.3ast stk.3ast strcopy.3ast strdup.3ast strelapsed.3ast strerror.3ast stresc.3ast streval.3ast strgid.3ast strmatch.3ast stropt.3ast strperm.3ast strsignal.3ast strsort.3ast strtape.3ast strton.3ast struid.3ast swap.3ast tab.3ast tm.3ast tmx.3ast tok.3ast touch.3ast tv.3ast
package: install done at Tue Oct 21 15:00:25 UTC 2025 in /nix/build/nix-6043-3752168367/source/arch/darwin.i386-64
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
/nix/store/zfj5m8dlzc78gcpph9adk2lzgmd08l8y-ksh93-1.0.10/lib/libshell.2.0.dylib: fixing dylib
error: install_name_tool: changing install names or rpaths can&#x27;t be redone for: /nix/store/zfj5m8dlzc78gcpph9adk2lzgmd08l8y-ksh93-1.0.10/lib/libshell.2.0.dylib (for architecture x86_64) because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ksh93
