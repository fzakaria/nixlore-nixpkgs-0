From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cm-rgb: drop
Date: Wed, 03 Jun 2026 23:33:14 +0000
Message-ID: <527533.r4423536291@nixpkgs.nixlore.dev>
In-Reply-To: <527533@nixpkgs.nixlore.dev>
References: <527533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527533#pullrequestreview-4423536291
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/i9y84f1bz0p4sbl4y2gvgfzjjb32a8ah-cm-rgb-0.3.6/bin/..cm-rgb-gui-wrapped-wrapped:60: PyGTKDeprecationWarning: Using positional arguments with the GObject constructor has been deprecated. Please specify keyword(s) for "value, lower, upper, step_increment, page_increment, page_size" or use a class specific constructor. See: https://wiki.gnome.org/Projects/PyGObject/InitializerDeprecations
  bright_value = Gtk.Adjustment(0, 0, 5, 1, 1, 0)
/nix/store/i9y84f1bz0p4sbl4y2gvgfzjjb32a8ah-cm-rgb-0.3.6/bin/..cm-rgb-gui-wrapped-wrapped:128: PyGTKDeprecationWarning: Using positional arguments with the GObject constructor has been deprecated. Please specify keyword(s) for "value, lower, upper, step_increment, page_increment, page_size" or use a class specific constructor. See: https://wiki.gnome.org/Projects/PyGObject/InitializerDeprecations
  bright_value = Gtk.Adjustment(0, 0, 5, 1, 1, 0)
/nix/store/i9y84f1bz0p4sbl4y2gvgfzjjb32a8ah-cm-rgb-0.3.6/bin/..cm-rgb-gui-wrapped-wrapped:199: PyGTKDeprecationWarning: Using positional arguments with the GObject constructor has been deprecated. Please specify keyword(s) for "value, lower, upper, step_increment, page_increment, page_size" or use a class specific constructor. See: https://wiki.gnome.org/Projects/PyGObject/InitializerDeprecations
  bright_value = Gtk.Adjustment(0, 0, 5, 1, 1, 0)
/nix/store/i9y84f1bz0p4sbl4y2gvgfzjjb32a8ah-cm-rgb-0.3.6/bin/..cm-rgb-gui-wrapped-wrapped:79: PyGTKDeprecationWarning: Using positional arguments with the GObject constructor has been deprecated. Please specify keyword(s) for "value, lower, upper, step_increment, page_increment, page_size" or use a class specific constructor. See: https://wiki.gnome.org/Projects/PyGObject/InitializerDeprecations
  speed_value = Gtk.Adjustment(0, 0, 5, 1, 1, 0)
Disabling all RGB
Traceback (most recent call last):
  File "/nix/store/i9y84f1bz0p4sbl4y2gvgfzjjb32a8ah-cm-rgb-0.3.6/bin/..cm-rgb-cli-wrapped-wrapped", line 24, in <module>
    @setup_group.resultcallback()
     ^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: 'Group' object has no attribute 'resultcallback'. Did you mean: 'result_callback'?
Traceback (most recent call last):
  File "/nix/store/i9y84f1bz0p4sbl4y2gvgfzjjb32a8ah-cm-rgb-0.3.6/bin/..cm-rgb-cli-wrapped-wrapped", line 24, in <module>
    @setup_group.resultcallback()
     ^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: 'Group' object has no attribute 'resultcallback'. Did you mean: 'result_callback'?
```
might be broken?
