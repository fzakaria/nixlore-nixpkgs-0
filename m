From: "me-it-is" <me-it-is@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: inkscape
Date: Sun, 03 May 2026 19:03:26 +0000
Message-ID: <516192.c4366928453@nixpkgs.nixlore.dev>
In-Reply-To: <516192@nixpkgs.nixlore.dev>
References: <516192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516192#issuecomment-4366928453
X-GitHub-Login: me-it-is
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every time i build it i seem to get different errors, some of the other ones ive gotten are
```
FAILED: [code=1] src/CMakeFiles/inkscape_base.dir/live_effects/lpe-pts2ellipse.cpp.o
/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/g++ -DBOOST_ATOMIC_DYN_LINK -DBOOST_ATOMIC_NO_LIB -DBOOST_FILESYSTEM_DYN_LINK ->
during GIMPLE pass: lsplit
In file included from /nix/store/acb8z99n4w5k8k7966p38g7wbhdyn4wb-lib2geom-1.4-dev/include/2geom-1.4.0/2geom/path.h:52,
                 from /nix/store/acb8z99n4w5k8k7966p38g7wbhdyn4wb-lib2geom-1.4-dev/include/2geom-1.4.0/2geom/pathvector.h:41,
                 from /build/inkscape-1.4.3_2025-12-25_0d15f75042/src/live_effects/parameter/parameter.h:15,
                 from /build/inkscape-1.4.3_2025-12-25_0d15f75042/src/live_effects/parameter/bool.h:15,
                 from /build/inkscape-1.4.3_2025-12-25_0d15f75042/src/live_effects/effect.h:13,
                 from /build/inkscape-1.4.3_2025-12-25_0d15f75042/src/live_effects/lpe-pts2ellipse.h:18,
                 from /build/inkscape-1.4.3_2025-12-25_0d15f75042/src/live_effects/lpe-pts2ellipse.cpp:15:
/nix/store/acb8z99n4w5k8k7966p38g7wbhdyn4wb-lib2geom-1.4-dev/include/2geom-1.4.0/2geom/bezier-curve.h: In member function 'Geom::Curve* Geom::Bezi>
/nix/store/acb8z99n4w5k8k7966p38g7wbhdyn4wb-lib2geom-1.4-dev/include/2geom-1.4.0/2geom/bezier-curve.h:267:12: internal compiler error: Segmentatio>
  267 |     Curve *portion(Coord f, Coord t) const override {
      |            ^~~~~~~
0x24bc4db diagnostic_context::diagnostic_impl(rich_location*, diagnostic_metadata const*, diagnostic_option_id, char const*, __va_list_tag (*) [1]>
        ???:0
0x24ce2ba internal_error(char const*, ...)
        ???:0
0x107cfb7 crash_signal(int)
        ???:0
0x122bb22 tree_ssa_split_loops()
        ???:0
Please submit a full bug report, with preprocessed source (by using -freport-bug).
Please include the complete backtrace with any bug report.
See <https://gcc.gnu.org/bugs/> for instructions.
```
```
FAILED: [code=1] src/CMakeFiles/inkscape_base.dir/extension/init.cpp.o
/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/g++ -DBOOST_ATOMIC_DYN_LINK -DBOOST_ATOMIC_NO_LIB -DBOOST_FILESYSTEM_DYN_LINK ->
In file included from /nix/store/f1jzlprx190bfspq1i56bd0r8q9lwy0x-boost-1.89.0-dev/include/boost/container_hash/hash.hpp:34,
                 from /nix/store/f1jzlprx190bfspq1i56bd0r8q9lwy0x-boost-1.89.0-dev/include/boost/functional/hash.hpp:6,
                 from /nix/store/acb8z99n4w5k8k7966p38g7wbhdyn4wb-lib2geom-1.4-dev/include/2geom-1.4.0/2geom/point.h:42,
                 from /nix/store/acb8z99n4w5k8k7966p38g7wbhdyn4wb-lib2geom-1.4-dev/include/2geom-1.4.0/2geom/affine.h:19,
                 from /build/inkscape-1.4.3_2025-12-25_0d15f75042/src/extension/internal/metafile-inout.h:24,
                 from /build/inkscape-1.4.3_2025-12-25_0d15f75042/src/extension/internal/emf-inout.h:19,
                 from /build/inkscape-1.4.3_2025-12-25_0d15f75042/src/extension/init.cpp:28:
/nix/store/sanx9fg8mry8mq92zhlm5qvb83qlxrlx-gcc-15.2.0/include/c++/15.2.0/complex:1719:8: error: expected initializer before ')' token [-Wtemplate>
 1719 |         {
      | ^
```
```
inkscape> FAILED: [code=1] src/CMakeFiles/inkscape_base.dir/live_effects/lpe-bounding-box.cpp.o
inkscape> /nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/g++ -DBOOST_ATOMIC_DYN_LINK -DBOOST_ATOMIC_NO_LIB -DBOOST_FILESYSTEM_DYN_LINK -DBOOST_FILESYSTEM_NO_LIB -DHAVE_CONFIG_H -DHAVE_X11 -DWITH_CSSBLEND -DWITH_MESH -DWITH_SVG2 -Dinkscape_base_EXPORTS -I/build/inkscape-1.4.3_2025-12-25_0d15f75042/build/src -I/build/inkscape-1.4.3_2025-12-25_0d15f75042/src -I/build/inkscape-1.4.3_2025-12-25_0d15f75042 -I/build/inkscape-1.4.3_2025-12-25_0d15f75042/build/include -I/build/inkscape-1.4.3_2025-12-25_0d15f75042/src/3rdparty/adaptagrams -isystem /nix/store/kw0yjwbvw6arwgwaa3p8rz46qsgy4626-glib-2.86.3-dev/include/glib-2.0 -isystem /nix/store/zcmsivndca5wmam9nwnbjrm0zkgykwfz-glib-2.86.3/lib/glib-2.0/include -isystem /nix/store/8zhjvm4vixgvg089nn4wv7hhxlp7qg2c-cairo-1.18.4-dev/include/cairo -isystem /nix/store/r7bp82svf04jqw3x7wnjlyr951jkf85k-freetype-2.14.2-dev/include/freetype2 -isystem /nix/store/kdsp5nlyl57gkjpjjqz95k82nyqix906-pango-1.57.0-dev/include/pango-1.0 -isystem /nix/store/ndr1qrjb4y4p66b51sf49x95mymmvr2l-harfbuzz-12.3.0-dev/include/harfbuzz -isystem /nix/store/13bw918ia0r1qjjq8nc5hc405gcm9dv9-poppler-glib-25.10.0-dev/include/poppler -isystem /nix/store/0j84dcfsm9c3sq4922w6vgcgdr7yydhc-librevenge-0.0.5/include/librevenge-0.0 -isystem /nix/store/9h23b0j50jcqfzsna3zyfp0irw2vklnc-libwpg-0.3.4/include/libwpg-0.3 -isystem /nix/store/49hs8gr2zvnrvgn133pq8ijyyl54fqm1-libvisio-0.1.10-dev/include/libvisio-0.1 -isystem /nix/store/kvc3lp07yid00gbisjy3acxwi1brnp0j-libcdr-0.1.8/include/libcdr-0.1 -isystem /nix/store/53i0wb0l7zs8gm6mv3df3yqvmmg23kk3-gdk-pixbuf-2.44.5-dev/include/gdk-pixbuf-2.0 -isystem /nix/store/fl75ki4bwr8lj8w63c1yr4v3np177sv7-gtk+3-3.24.52-dev/include/gtk-3.0/unix-print -isystem /nix/store/fl75ki4bwr8lj8w63c1yr4v3np177sv7-gtk+3-3.24.52-dev/include/gtk-3.0 -isystem /nix/store/p0bi8sca640fnh7vkc90yvsadd0kahh8-at-spi2-core-2.58.3-dev/include/atk-1.0 -isystem /nix/store/zwmjldg8dwxp0y3nndgcr4y00kzndwzj-glibmm-2.66.8-dev/include/giomm-2.4 -isystem /nix/store/lkbw0zs04b055d0fw5vis981m90by4rk-glibmm-2.66.8/lib/giomm-2.4/include -isystem /nix/store/zwmjldg8dwxp0y3nndgcr4y00kzndwzj-glibmm-2.66.8-dev/include/glibmm-2.4 -isystem /nix/store/lkbw0zs04b055d0fw5vis981m90by4rk-glibmm-2.66.8/lib/glibmm-2.4/include -isystem /nix/store/838fyvk2609hi62qgc7p98xjjbmv8dli-libsigc++-2.12.1-dev/include/sigc++-2.0 -isystem /nix/store/4xbjwiy4cgccj7m0444w6aflrwdyp7am-libsigc++-2.12.1/lib/sigc++-2.0/include -isystem /nix/store/fb91gvm72vj99k030ada3xijjfz40h29-gtkmm-3.24.10-dev/include/gtkmm-3.0 -isystem /nix/store/hk7p8i44h2770n1336gkxg28a5avgln5-gtkmm-3.24.10/lib/gtkmm-3.0/include -isystem /nix/store/fb91gvm72vj99k030ada3xijjfz40h29-gtkmm-3.24.10-dev/include/gdkmm-3.0 -isystem /nix/store/hk7p8i44h2770n1336gkxg28a5avgln5-gtkmm-3.24.10/lib/gdkmm-3.0/include -isystem /nix/store/sw9kd4bwmq4w93h39pkmlid3l7412qf9-atkmm-2.28.4-dev/include/atkmm-1.6 -isystem /nix/store/a03s5j9v5zni0gxpfa7gfrq184bl87qr-atkmm-2.28.4/lib/atkmm-1.6/include -isystem /nix/store/vf6wapwgy7zl250sr6kb8aldghf8l66p-cairomm-1.14.5-dev/include/cairomm-1.0 -isystem /nix/store/9z2zmfl2jcaln9jc80qc64awyyz5zmck-cairomm-1.14.5/lib/cairomm-1.0/include -isystem /nix/store/96rk51il6nfwyhkb3yqdxsjk8izf0jm7-pangomm-2.46.4-dev/include/pangomm-1.4 -isystem /nix/store/fxldsv1g1kg42q7qq8wjsj2b08gg0s2r-pangomm-2.46.4/lib/pangomm-1.4/include -isystem /nix/store/x0sdfqfbvk9f64a2j7qni0zj7ib2q11c-gspell-1.14.3-dev/include/gspell-1 -isystem /nix/store/klm06dygj5ma6yxs292yhzmcl8qynnj8-enchant-2.6.9-dev/include/enchant-2 -isystem /nix/store/rccw1fach732mpczw12kf2ipwqb694i3-gtksourceview-4.8.4-dev/include/gtksourceview-4 -isystem /nix/store/6sirsgrlw5wpjb61v07sbgs4sfsfdwx6-libxml2-2.15.1-dev/include/libxml2 -isystem /nix/store/iywqrf24agg2xw299l19wif9809cl0ms-graphicsmagick-1.3.46/include/GraphicsMagick -isystem /nix/store/acb8z99n4w5k8k7966p38g7wbhdyn4wb-lib2geom-1.4-dev/include/2geom-1.4.0 -DG_DISABLE_ASSERT -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -DGLIBMM_DISABLE_DEPRECATED -DGTKMM_DISABLE_DEPRECATED -DGDKMM_DISABLE_DEPRECATED -DGTK_DISABLE_DEPRECATED -DGDK_DISABLE_DEPRECATED -fstack-protector-strong -Werror=format -Werror=format-security -Werror=ignored-qualifiers -Werror=return-type -Wno-switch -Wmisleading-indentation -Wstrict-null-sentinel -D_GNU_SOURCE -fopenmp -DSIGCXX_DISABLE_DEPRECATED -O3 -DNDEBUG -std=gnu++20 -fPIC   -pthread -fPIC -fdiagnostics-color -MD -MT src/CMakeFiles/inkscape_base.dir/live_effects/lpe-bounding-box.cpp.o -MF src/CMakeFiles/inkscape_base.dir/live_effects/lpe-bounding-box.cpp.o.d -o src/CMakeFiles/inkscape_base.dir/live_effects/lpe-bounding-box.cpp.o -c /build/inkscape-1.4.3_2025-12-25_0d15f75042/src/live_effects/lpe-bounding-box.cpp
inkscape> In file included from /nix/store/f1jzlprx190bfspq1i56bd0r8q9lwy0x-boost-1.89.0-dev/include/boost/math/special_functions/fpclassify.hpp:21,
inkscape>                  from /nix/store/acb8z99n4w5k8k7966p38g7wbhdyn4wb-lib2geom-1.4-dev/include/2geom-1.4.0/2geom/math-utils.h:43,
inkscape>                  from /nix/store/acb8z99n4w5k8k7966p38g7wbhdyn4wb-lib2geom-1.4-dev/include/2geom-1.4.0/2geom/point.h:47,
inkscape>                  from /nix/store/acb8z99n4w5k8k7966p38g7wbhdyn4wb-lib2geom-1.4-dev/include/2geom-1.4.0/2geom/intersection.h:38,
inkscape>                  from /nix/store/acb8z99n4w5k8k7966p38g7wbhdyn4wb-lib2geom-1.4-dev/include/2geom-1.4.0/2geom/path.h:50,
inkscape>                  from /nix/store/acb8z99n4w5k8k7966p38g7wbhdyn4wb-lib2geom-1.4-dev/include/2geom-1.4.0/2geom/pathvector.h:41,
inkscape>                  from /build/inkscape-1.4.3_2025-12-25_0d15f75042/src/live_effects/parameter/parameter.h:15,
inkscape>                  from /build/inkscape-1.4.3_2025-12-25_0d15f75042/src/live_effects/parameter/bool.h:15,
inkscape>                  from /build/inkscape-1.4.3_2025-12-25_0d15f75042/src/live_effects/effect.h:13,
inkscape>                  from /build/inkscape-1.4.3_2025-12-25_0d15f75042/src/live_effects/lpe-bounding-box.h:13,
inkscape>                  from /build/inkscape-1.4.3_2025-12-25_0d15f75042/src/live_effects/lpe-bounding-box.cpp:8:
inkscape> /nix/store/f1jzlprx190bfspq1i56bd0r8q9lwy0x-boost-1.89.0-dev/include/boost/math/special_functions/detail/fp_traits.hpp:213:97: internal compiler error: Segmentation fault
inkscape>   213 |     BOOST_MATH_GPU_ENABLED static void get_bits(float x, uint32_t& a) { std::memcpy(&a, &x, 4); }
inkscape>       |                                                                                                 ^
inkscape> 0x24bc4db diagnostic_context::diagnostic_impl(rich_location*, diagnostic_metadata const*, diagnostic_option_id, char const*, __va_list_tag (*) [1], diagnostic_t)
inkscape> 	???:0
inkscape> 0x24ce2ba internal_error(char const*, ...)
inkscape> 	???:0
inkscape> 0x107cfb7 crash_signal(int)
inkscape> 	???:0
inkscape> 0xae4ec3 ggc_set_mark(void const*)
inkscape> 	???:0
inkscape> 0xa17767 gt_ggc_mx_lang_tree_node(void*)
inkscape> 	???:0
inkscape> 0x1075401 mark_ident(cpp_reader*, ht_identifier*, void const*)
inkscape> 	???:0
inkscape> 0x2521116 ht_forall(ht*, int (*)(cpp_reader*, ht_identifier*, void const*), void const*)
inkscape> 	???:0
inkscape> 0x10759d6 ggc_mark_stringpool()
inkscape> 	???:0
inkscape> 0xcd0f48 ggc_mark_roots()
inkscape> 	???:0
inkscape> 0xae58c8 ggc_collect(ggc_collect)
inkscape> 	???:0
inkscape> 0xb758be cgraph_node::finalize_function(tree_node*, bool)
inkscape> 	???:0
inkscape> 0x9f8447 expand_or_defer_fn(tree_node*)
inkscape> 	???:0
inkscape> 0x982ffd cp_parser_function_definition_after_declarator(cp_parser*, bool)
inkscape> 	???:0
inkscape> 0x984dfc cp_parser_late_parsing_for_member(cp_parser*, tree_node*)
inkscape> 	???:0
inkscape> 0x966e8f cp_parser_class_specifier(cp_parser*)
inkscape> 	???:0
inkscape> 0x967904 cp_parser_type_specifier(cp_parser*, int, cp_decl_specifier_seq*, bool, int*, bool*)
inkscape> 	???:0
inkscape> 0x984fe5 cp_parser_decl_specifier_seq(cp_parser*, int, cp_decl_specifier_seq*, int*)
inkscape> 	???:0
inkscape> 0x98b46b cp_parser_single_declaration(cp_parser*, vec<deferred_access_check, va_gc, vl_embed>*, bool, bool, bool*)
inkscape> 	???:0
inkscape> 0x98c4a3 cp_parser_explicit_specialization(cp_parser*)
inkscape> 	???:0
inkscape> 0x9977a0 cp_parser_declaration(cp_parser*, tree_node*)
inkscape> 	???:0
inkscape> Please submit a full bug report, with preprocessed source (by using -freport-bug).
inkscape> Please include the complete backtrace with any bug report.
inkscape> See <https://gcc.gnu.org/bugs/> for instructions.
```
