From: "SyntaxualSugar" <SyntaxualSugar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: orca-slicer: Crashes and No preview
Date: Fri, 24 Apr 2026 22:03:32 +0000
Message-ID: <513195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513195
X-GitHub-Login: SyntaxualSugar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

The app launches but no model preview is ever shown. Opening preferences causes the app to crash. 

### Steps to reproduce

1. Open orca-slicer
2. See that the preview pane does not load
3. Drag and drop an stl to the app
4. See that the preview pane still does not load
5. Open preferences from the hamburger menu and the app should crash

### Expected behaviour

The preview pane should be shown and the app should not crash when preferences is opened.

### Screenshots

_No response_

### Relevant log output

```console
orca-slicer                                                                                                                                                               ─╯
[2026-04-24 16:53:12.186723] [0x00007f5ed51d2a80] [trace]   Initializing StaticPrintConfigs
add font of HarmonyOS_Sans_SC_Bold returns 1
add font of HarmonyOS_Sans_SC_Regular returns 1
add font of NanumGothic-Regular returns 1
add font of NanumGothic-Bold returns 1
loading network module at /home/trenton/.config/OrcaSlicer/plugins/libbambu_networking.so
after dlopen, network_module is 0x55f56dad1430

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.220: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.220: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.220: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.221: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.221: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.221: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.222: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.222: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.223: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.223: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.224: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.224: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.224: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.224: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.224: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.224: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.225: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.225: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.340: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.341: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.341: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.341: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.341: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.341: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.341: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.341: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.341: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.344: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.345: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.345: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.345: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.345: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.345: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.345: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.345: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.345: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.345: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.349: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.349: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.454: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.454: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.454: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.454: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.459: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.459: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.459: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.459: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.461: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.461: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.462: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.462: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.466: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.466: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.466: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.466: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.470: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.470: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.470: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.470: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.474: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.474: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.474: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.474: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.478: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.478: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.478: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.478: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.481: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.481: gtk_widget_set_size_request: assertion 'width >= -1' failed

** (orca-slicer:27686): CRITICAL **: 16:53:14.499: Cannot register URI scheme wxfs more than once

** (orca-slicer:27686): CRITICAL **: 16:53:14.499: Cannot register URI scheme memory more than once

** (orca-slicer:27686): CRITICAL **: 16:53:14.558: Cannot register URI scheme wxfs more than once

** (orca-slicer:27686): CRITICAL **: 16:53:14.558: Cannot register URI scheme memory more than once

** (orca-slicer:27686): CRITICAL **: 16:53:14.566: Cannot register URI scheme wxfs more than once

** (orca-slicer:27686): CRITICAL **: 16:53:14.566: Cannot register URI scheme memory more than once

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.575: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.575: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.575: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.575: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.575: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.575: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.580: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.580: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.580: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.580: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.580: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.580: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.581: gtk_window_resize: assertion 'width > 0' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.581: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.611: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.612: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.612: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.612: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.612: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.612: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.613: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.613: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.613: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.613: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.614: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.614: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.615: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.615: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.615: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.687: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.687: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.687: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.687: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.687: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.687: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.688: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.688: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.688: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.689: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.689: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.689: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.690: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.690: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.690: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.804: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.804: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.804: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.804: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.804: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.805: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.805: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.806: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.806: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.806: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.806: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.806: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.807: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.817: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.817: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.817: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.818: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.828: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.828: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.828: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.828: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.830: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.830: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.830: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.830: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.831: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.831: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.831: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.835: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.835: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.835: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.835: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.840: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.840: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.840: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.841: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.841: gtk_window_resize: assertion 'height > 0' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.852: gtk_widget_event: assertion 'WIDGET_REALIZED_FOR_EVENT (widget, event)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:14.852: gtk_widget_event: assertion 'WIDGET_REALIZED_FOR_EVENT (widget, event)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:15.163: gtk_widget_set_size_request: assertion 'width >= -1' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:15.163: gtk_widget_set_size_request: assertion 'width >= -1' failed
{I removed network interface information here.}

No such file or directory

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:17.397: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:17.397: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:17.400: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:17.400: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:17.402: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:17.405: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:17.405: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:17.484: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:17.484: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:17.487: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:17.487: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:17.489: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:17.491: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:17.491: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:20.188: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:20.188: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:20.197: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:20.198: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:20.199: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:20.210: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:27686): Gtk-CRITICAL **: 16:53:20.211: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.2-zen2, NixOS, 26.05 (Yarara), 26.05.20260102.fb7944c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source`

### Notify maintainers

 @zhaofengli  @ovlach @pinpox @liberodark 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513195
