From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recode: 3.7.14 -> 3.7.15
Date: Fri, 09 Jan 2026 10:49:42 +0000
Message-ID: <476513.c3728396051@nixpkgs.nixlore.dev>
In-Reply-To: <476513@nixpkgs.nixlore.dev>
References: <476513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476513#issuecomment-3728396051
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bombono` also fails on master.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 476513`
Commit: `cda8ed29f0ba19538107d45b44dbe912b4b8958c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- bombono

  :white_check_mark: 8 packages built:

- ding
- enca
- fancy-motd
- fortune
- gtypist
- plowshare
- recode
- xcowsay

---

Error logs: `x86_64-linux`

bombono
<pre>/nix/store/iam2l18kkwyqchchz4lshjmx896ypr78-glibmm-2.66.8-dev/include/glibmm-2.4/glibmm/helperlist.h:70:16:   required from here
   70 |   virtual void erase(iterator start, iterator stop)
      |                ^~~~~
/nix/store/iam2l18kkwyqchchz4lshjmx896ypr78-glibmm-2.66.8-dev/include/glibmm-2.4/glibmm/helperlist.h:73:13: warning: implicitly-declared ‘Glib::List_Cpp_Iterator&lt;_GtkMenuItem, Gtk::MenuItem&gt;&amp; Glib::List_Cpp_Iterator&lt;_GtkMenuItem, Gtk::MenuItem&gt;::operator=(const Glib::List_Cpp_Iterator&lt;_GtkMenuItem, Gtk::MenuItem&gt;&amp;)’ is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wdeprecated-copy-Wdeprecated-copy8;;]
   73 |       start = erase(start); // Implemented in derived class.
      |       ~~~~~~^~~~~~~~~~~~~~
/nix/store/iam2l18kkwyqchchz4lshjmx896ypr78-glibmm-2.66.8-dev/include/glibmm-2.4/glibmm/containers.h:192:3: note: because ‘Glib::List_Cpp_Iterator&lt;_GtkMenuItem, Gtk::MenuItem&gt;’ has user-provided ‘Glib::List_Cpp_Iterator&lt;T_Impl, T_IFace&gt;::List_Cpp_Iterator(const Self&amp;) [with T_Impl = _GtkMenuItem; T_IFace = Gtk::MenuItem; Self = Glib::List_Cpp_Iterator&lt;_GtkMenuItem, Gtk::MenuItem&gt;]’
  192 |   List_Cpp_Iterator(const Self&amp; src) : head_(src.head_), node_(src.node_) {}
      |   ^~~~~~~~~~~~~~~~~
/nix/store/iam2l18kkwyqchchz4lshjmx896ypr78-glibmm-2.66.8-dev/include/glibmm-2.4/glibmm/helperlist.h: In instantiation of ‘void Glib::HelperList&lt;T_Child, T_CppElement, T_Iterator&gt;::erase(iterator, iterator) [with T_Child = Gtk::Box_Helpers::Child; T_CppElement = const Gtk::Box_Helpers::Element; T_Iterator = Glib::List_Iterator&lt;Gtk::Box_Helpers::Child&gt;; iterator = Glib::List_Iterator&lt;Gtk::Box_Helpers::Child&gt;]’:
/nix/store/iam2l18kkwyqchchz4lshjmx896ypr78-glibmm-2.66.8-dev/include/glibmm-2.4/glibmm/helperlist.h:70:16:   required from here
   70 |   virtual void erase(iterator start, iterator stop)
      |                ^~~~~
/nix/store/iam2l18kkwyqchchz4lshjmx896ypr78-glibmm-2.66.8-dev/include/glibmm-2.4/glibmm/helperlist.h:73:13: warning: implicitly-declared ‘Glib::List_Iterator&lt;Gtk::Box_Helpers::Child&gt;&amp; Glib::List_Iterator&lt;Gtk::Box_Helpers::Child&gt;::operator=(const Glib::List_Iterator&lt;Gtk::Box_Helpers::Child&gt;&amp;)’ is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wdeprecated-copy-Wdeprecated-copy8;;]
   73 |       start = erase(start); // Implemented in derived class.
      |       ~~~~~~^~~~~~~~~~~~~~
/nix/store/iam2l18kkwyqchchz4lshjmx896ypr78-glibmm-2.66.8-dev/include/glibmm-2.4/glibmm/containers.h:78:3: note: because ‘Glib::List_Iterator&lt;Gtk::Box_Helpers::Child&gt;’ has user-provided ‘Glib::List_Iterator&lt;T&gt;::List_Iterator(const Self&amp;) [with T = Gtk::Box_Helpers::Child; Self = Glib::List_Iterator&lt;Gtk::Box_Helpers::Child&gt;]’
   78 |   List_Iterator(const Self&amp; src) : head_(src.head_), node_(src.node_) {}
      |   ^~~~~~~~~~~~~
scons: building terminated because of errors.</pre>
