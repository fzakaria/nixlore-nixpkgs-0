From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chewing-editor: 0.1.1 -> 0.1.2
Date: Tue, 21 Oct 2025 09:35:52 +0000
Message-ID: <454126.c3425646408@nixpkgs.nixlore.dev>
In-Reply-To: <454126@nixpkgs.nixlore.dev>
References: <454126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454126#issuecomment-3425646408
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454126`
Commit: [`e5a0743f2b5794c6c8169dc13ab8bacec200dd30`](https://github.com/NixOS/nixpkgs/commit/e5a0743f2b5794c6c8169dc13ab8bacec200dd30) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e5a0743f2b5794c6c8169dc13ab8bacec200dd30..pull/454126/head))
Merge: [`a9056ac941b420bc01e35d81e52f56e4d7985dee`](https://github.com/NixOS/nixpkgs/commit/a9056ac941b420bc01e35d81e52f56e4d7985dee)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18679301733

---
### `x86_64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- chewing-editor

---

Error logs: `x86_64-darwin`

chewing-editor
<pre>Undefined symbols for architecture x86_64:
  &quot;_chewing_delete&quot;, referenced from:
      UserphraseModel::UserphraseModel(QObject*, char const*) in UserphraseModel.cpp.o
  &quot;_chewing_new2&quot;, referenced from:
      UserphraseModel::UserphraseModel(QObject*, char const*) in UserphraseModel.cpp.o
  &quot;_chewing_userphrase_add&quot;, referenced from:
      UserphraseModel::add(QString const&amp;, QString const&amp;) in UserphraseModel.cpp.o
  &quot;_chewing_userphrase_enumerate&quot;, referenced from:
      UserphraseModel::refresh() in UserphraseModel.cpp.o
  &quot;_chewing_userphrase_get&quot;, referenced from:
      UserphraseModel::refresh() in UserphraseModel.cpp.o
  &quot;_chewing_userphrase_has_next&quot;, referenced from:
      UserphraseModel::refresh() in UserphraseModel.cpp.o
  &quot;_chewing_userphrase_remove&quot;, referenced from:
      UserphraseModel::remove(QList&lt;QModelIndex&gt;) in UserphraseModel.cpp.o
ld: symbol(s) not found for architecture x86_64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/chewing-editor.dir/build.make:319: chewing-editor.app/Contents/MacOS/chewing-editor] Error 1
make[1]: *** [CMakeFiles/Makefile2:416: CMakeFiles/chewing-editor.dir/all] Error 2
make: *** [Makefile:166: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- chewing-editor

---

Error logs: `aarch64-darwin`

chewing-editor
<pre>Undefined symbols for architecture arm64:
  &quot;_chewing_delete&quot;, referenced from:
      UserphraseModel::UserphraseModel(QObject*, char const*) in UserphraseModel.cpp.o
  &quot;_chewing_new2&quot;, referenced from:
      UserphraseModel::UserphraseModel(QObject*, char const*) in UserphraseModel.cpp.o
  &quot;_chewing_userphrase_add&quot;, referenced from:
      UserphraseModel::add(QString const&amp;, QString const&amp;) in UserphraseModel.cpp.o
  &quot;_chewing_userphrase_enumerate&quot;, referenced from:
      UserphraseModel::refresh() in UserphraseModel.cpp.o
  &quot;_chewing_userphrase_get&quot;, referenced from:
      UserphraseModel::refresh() in UserphraseModel.cpp.o
  &quot;_chewing_userphrase_has_next&quot;, referenced from:
      UserphraseModel::refresh() in UserphraseModel.cpp.o
  &quot;_chewing_userphrase_remove&quot;, referenced from:
      UserphraseModel::remove(QList&lt;QModelIndex&gt;) in UserphraseModel.cpp.o
ld: symbol(s) not found for architecture arm64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/chewing-editor.dir/build.make:319: chewing-editor.app/Contents/MacOS/chewing-editor] Error 1
make[1]: *** [CMakeFiles/Makefile2:416: CMakeFiles/chewing-editor.dir/all] Error 2
make: *** [Makefile:166: all] Error 2</pre>
