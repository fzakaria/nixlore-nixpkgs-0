From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffstat: 1.68 -> 1.69
Date: Fri, 01 May 2026 14:06:05 +0000
Message-ID: <511025.c4359663099@nixpkgs.nixlore.dev>
In-Reply-To: <511025@nixpkgs.nixlore.dev>
References: <511025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511025#issuecomment-4359663099
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511025`
Commit: `f859ff19386f327560fc22ee95cae3524739a0b0`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- bombono
- diffoscope
- diffoscope.dist
- diffoscope.man
- tests.writers.data.toml
- xloadimage

  :white_check_mark: 84 packages built:

- airgeddon
- bootiso
- ccze
- ccze.dev
- ccze.lib
- ccze.man
- cdrkit
- cloud-init
- cloud-init.dist
- cloud-utils
- cloud-utils.guest
- code-server
- devede
- devede.dist
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- diffstat
- distrobuilder
- gnome-boxes
- guestfs-tools
- hollywood
- hydra
- hydra.doc
- jxrlib
- libguestfs (python313Packages.guestfs)
- libguestfs-with-appliance
- libguestfs-with-appliance.guestfsd
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- nbdkit
- python313Packages.imagecodecs
- python313Packages.imagecodecs.dist
- python313Packages.osc
- python313Packages.osc.dist
- python313Packages.swcgeom
- python313Packages.swcgeom.dist
- python314Packages.guestfs
- python314Packages.guestfs.guestfsd
- python314Packages.imagecodecs
- python314Packages.imagecodecs.dist
- python314Packages.osc
- python314Packages.osc.dist
- python314Packages.swcgeom
- python314Packages.swcgeom.dist
- quilt
- seconlay
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.writers.data.json
- tests.writers.data.yaml
- ucspi-tcp
- vagrant
- virt-v2v
- vmctl
- wimlib
- woeusb
- zpool-auto-expand-partitions

---

Error logs: `x86_64-linux`

bombono
<pre>/nix/store/zwmjldg8dwxp0y3nndgcr4y00kzndwzj-glibmm-2.66.8-dev/include/glibmm-2.4/glibmm/helperlist.h:70:16:   required from here
   70 |   virtual void erase(iterator start, iterator stop)
      |                ^~~~~
/nix/store/zwmjldg8dwxp0y3nndgcr4y00kzndwzj-glibmm-2.66.8-dev/include/glibmm-2.4/glibmm/helperlist.h:73:13: warning: implicitly-declared ‘Glib::List_Cpp_Iterator&lt;_GtkMenuItem, Gtk::MenuItem&gt;&amp; Glib::List_Cpp_Iterator&lt;_GtkMenuItem, Gtk::MenuItem&gt;::operator=(const Glib::List_Cpp_Iterator&lt;_GtkMenuItem, Gtk::MenuItem&gt;&amp;)’ is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wdeprecated-copy-Wdeprecated-copy8;;]
   73 |       start = erase(start); // Implemented in derived class.
      |       ~~~~~~^~~~~~~~~~~~~~
/nix/store/zwmjldg8dwxp0y3nndgcr4y00kzndwzj-glibmm-2.66.8-dev/include/glibmm-2.4/glibmm/containers.h:192:3: note: because ‘Glib::List_Cpp_Iterator&lt;_GtkMenuItem, Gtk::MenuItem&gt;’ has user-provided ‘Glib::List_Cpp_Iterator&lt;T_Impl, T_IFace&gt;::List_Cpp_Iterator(const Self&amp;) [with T_Impl = _GtkMenuItem; T_IFace = Gtk::MenuItem; Self = Glib::List_Cpp_Iterator&lt;_GtkMenuItem, Gtk::MenuItem&gt;]’
  192 |   List_Cpp_Iterator(const Self&amp; src) : head_(src.head_), node_(src.node_) {}
      |   ^~~~~~~~~~~~~~~~~
/nix/store/zwmjldg8dwxp0y3nndgcr4y00kzndwzj-glibmm-2.66.8-dev/include/glibmm-2.4/glibmm/helperlist.h: In instantiation of ‘void Glib::HelperList&lt;T_Child, T_CppElement, T_Iterator&gt;::erase(iterator, iterator) [with T_Child = Gtk::Box_Helpers::Child; T_CppElement = const Gtk::Box_Helpers::Element; T_Iterator = Glib::List_Iterator&lt;Gtk::Box_Helpers::Child&gt;; iterator = Glib::List_Iterator&lt;Gtk::Box_Helpers::Child&gt;]’:
/nix/store/zwmjldg8dwxp0y3nndgcr4y00kzndwzj-glibmm-2.66.8-dev/include/glibmm-2.4/glibmm/helperlist.h:70:16:   required from here
   70 |   virtual void erase(iterator start, iterator stop)
      |                ^~~~~
/nix/store/zwmjldg8dwxp0y3nndgcr4y00kzndwzj-glibmm-2.66.8-dev/include/glibmm-2.4/glibmm/helperlist.h:73:13: warning: implicitly-declared ‘Glib::List_Iterator&lt;Gtk::Box_Helpers::Child&gt;&amp; Glib::List_Iterator&lt;Gtk::Box_Helpers::Child&gt;::operator=(const Glib::List_Iterator&lt;Gtk::Box_Helpers::Child&gt;&amp;)’ is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wdeprecated-copy-Wdeprecated-copy8;;]
   73 |       start = erase(start); // Implemented in derived class.
      |       ~~~~~~^~~~~~~~~~~~~~
/nix/store/zwmjldg8dwxp0y3nndgcr4y00kzndwzj-glibmm-2.66.8-dev/include/glibmm-2.4/glibmm/containers.h:78:3: note: because ‘Glib::List_Iterator&lt;Gtk::Box_Helpers::Child&gt;’ has user-provided ‘Glib::List_Iterator&lt;T&gt;::List_Iterator(const Self&amp;) [with T = Gtk::Box_Helpers::Child; Self = Glib::List_Iterator&lt;Gtk::Box_Helpers::Child&gt;]’
   78 |   List_Iterator(const Self&amp; src) : head_(src.head_), node_(src.node_) {}
      |   ^~~~~~~~~~~~~
scons: building terminated because of errors.</pre>

tests.writers.data.toml
<pre>Checking:
data.toml matches
--- /nix/store/na3dif5gswax1ah0m80br4zb2mh0v3if-data.toml
+++ /nix/store/3qxcvah7pbcq318q7hl083bw084hl1r7-data.toml-expected
@@ -1 +1 @@
-hello = &#x27;world&#x27;
+hello = &quot;world&quot;

Contents must be equal, but were not!

+: expected,   at /nix/store/3qxcvah7pbcq318q7hl083bw084hl1r7-data.toml-expected
-: unexpected, at /nix/store/na3dif5gswax1ah0m80br4zb2mh0v3if-data.toml</pre>

xloadimage
<pre>  316 | { unsigned int   p, e;
      | ^
xloadimage.h:55:5: error: prototype declaration
   55 | int findImage();
      |     ^~~~~~~~~
config.c: In function &#x27;expandPath&#x27;:
config.c:454:7: warning: old-style function definition [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition8;;]
  454 | char *expandPath(p)
      |       ^~~~~~~~~~
config.c:456:1: error: number of arguments doesn&#x27;t match prototype
  456 | { char buf1[BUFSIZ], buf2[BUFSIZ];
      | ^
xloadimage.h:54:7: error: prototype declaration
   54 | char *expandPath(); /* path.c */
      |       ^~~~~~~~~~
make: *** [Makefile:34: misc.o] Error 1
make: *** [Makefile:34: options.o] Error 1
make: *** [Makefile:34: new.o] Error 1
make: *** [Makefile:34: config.o] Error 1
make: *** [Makefile:34: img.o] Error 1</pre>
