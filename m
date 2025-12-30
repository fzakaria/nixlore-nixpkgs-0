From: "c6rg0" <c6rg0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 6.0.4 -> 6.0.7
Date: Tue, 30 Dec 2025 21:36:40 +0000
Message-ID: <475394.c3700615234@nixpkgs.nixlore.dev>
In-Reply-To: <475394@nixpkgs.nixlore.dev>
References: <475394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475394#issuecomment-3700615234
X-GitHub-Login: c6rg0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475394`
Commit: `73ec78bd82b6bffd1a552637823cb1d7c7e29fcd`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- iaito

  :white_check_mark: 13 packages built:

- apkleaks
- apkleaks.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- jadx
- python313Packages.r2pipe
- python313Packages.r2pipe.dist
- python314Packages.r2pipe
- python314Packages.r2pipe.dist
- quark-engine
- quark-engine.dist
- radare2

---

Error logs: `x86_64-linux`

iaito
<pre>../core/Iaito.cpp: In member function &#x27;QList&lt;AnalVTableDescription&gt; IaitoCore::getAnalClassVTables(const QString&amp;)&#x27;:
../core/Iaito.cpp:3571:5: error: &#x27;RVector&#x27; was not declared in this scope; did you mean &#x27;QVector&#x27;?
 3571 |     RVector *vtables = r_anal_class_vtable_get_all(core-&gt;anal, cls.toUtf8().constData());
      |     ^~~~~~~
      |     QVector
../core/Iaito.cpp:3571:14: error: &#x27;vtables&#x27; was not declared in this scope
 3571 |     RVector *vtables = r_anal_class_vtable_get_all(core-&gt;anal, cls.toUtf8().constData());
      |              ^~~~~~~
../core/Iaito.cpp:3586:5: error: &#x27;r_vector_free&#x27; was not declared in this scope; did you mean &#x27;r_event_free&#x27;?
 3586 |     r_vector_free(vtables);
      |     ^~~~~~~~~~~~~
      |     r_event_free
[435/596] Compiling C++ object iaito.p/Main.cpp.o
[436/596] Compiling C++ object iaito.p/common_RichTextPainter.cpp.o
[437/596] Compiling C++ object iaito.p/widgets_OverviewView.cpp.o
[438/596] Compiling C++ object iaito.p/dialogs_AboutDialog.cpp.o
[439/596] Compiling C++ object iaito.p/widgets_DisassemblerGraphView.cpp.o
[440/596] Compiling C++ object iaito.p/dialogs_CommentsDialog.cpp.o
[441/596] Compiling C++ object iaito.p/dialogs_InitialOptionsDialog.cpp.o
ninja: build stopped: subcommand failed.</pre>
