From: "cesargomez89" <cesargomez89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: Build failure: telegram-desktop (zip.h: No such file or directory)
Date: Fri, 13 Mar 2026 16:09:20 +0000
Message-ID: <497549.c4056255136@nixpkgs.nixlore.dev>
In-Reply-To: <497549@nixpkgs.nixlore.dev>
References: <497549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497549#issuecomment-4056255136
X-GitHub-Login: cesargomez89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hello, Is this related?
```bash

~/p/dotflakes  nix log /nix/store/zxsv6dxxhpccw2g9yd5d7nd6ixbd2w4p-telegram-desktop-unwrapped-6.4.1.drv    ✘ 1 main 󰁯    
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/8219j47iw2iiim76dlszn265a32jd4c4-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PA>
Version: 6.4.1
-- The C compiler identification is GNU 14.3.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/0j1ajvl2qwwb9n5a91hzd0j98fk9fa3k-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/0j1ajvl2qwwb9n5a91hzd0j98fk9fa3k-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test DESKTOP_APP__Wall_EXISTS
-- Performing Test DESKTOP_APP__Wall_EXISTS - Success
-- Performing Test DESKTOP_APP__Wextra_EXISTS
-- Performing Test DESKTOP_APP__Wextra_EXISTS - Success
-- Performing Test DESKTOP_APP__Wno_unused_parameter_EXISTS
-- Performing Test DESKTOP_APP__Wno_unused_parameter_EXISTS - Success
-- Performing Test DESKTOP_APP__Wno_switch_EXISTS
-- Performing Test DESKTOP_APP__Wno_switch_EXISTS - Success
-- Performing Test DESKTOP_APP__Wno_maybe_uninitialized_EXISTS
-- Performing Test DESKTOP_APP__Wno_maybe_uninitialized_EXISTS - Success
-- Performing Test DESKTOP_APP__Wno_missing_field_initializers_EXISTS
-- Performing Test DESKTOP_APP__Wno_missing_field_initializers_EXISTS - Success
-- Performing Test DESKTOP_APP__Wno_sign_compare_EXISTS
-- Performing Test DESKTOP_APP__Wno_sign_compare_EXISTS - Success
-- Performing Test DESKTOP_APP__Wno_deprecated_EXISTS
-- Performing Test DESKTOP_APP__Wno_deprecated_EXISTS - Success
-- Performing Test DESKTOP_APP__Wno_alloc_size_larger_than_EXISTS
-- Performing Test DESKTOP_APP__Wno_alloc_size_larger_than_EXISTS - Success
-- Performing Test DESKTOP_APP__Wno_free_nonheap_object_EXISTS
-- Performing Test DESKTOP_APP__Wno_free_nonheap_object_EXISTS - Success
-- Performing Test DESKTOP_APP__Wno_stringop_overflow_EXISTS
-- Performing Test DESKTOP_APP__Wno_stringop_overflow_EXISTS - Success
-- Performing Test DESKTOP_APP__Wno_stringop_overread_EXISTS
-- Performing Test DESKTOP_APP__Wno_stringop_overread_EXISTS - Success
-- Performing Test DESKTOP_APP__Wno_odr_EXISTS
-- Performing Test DESKTOP_APP__Wno_odr_EXISTS - Success
-- Performing Test DESKTOP_APP__Wno_inline_EXISTS
-- Performing Test DESKTOP_APP__Wno_inline_EXISTS - Success
-- Performing Test DESKTOP_APP__pthread_EXISTS
-- Performing Test DESKTOP_APP__pthread_EXISTS - Success
-- Performing Test DESKTOP_APP__Wl___as_needed_EXISTS
-- Performing Test DESKTOP_APP__Wl___as_needed_EXISTS - Success
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
-- Found OpenGL: /nix/store/44iwa5fdrx4hgzf3l9j9q9y5zffwgigy-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/ky8rr6hskbg7z5c527dz686mvsx9vwm7-vulkan-headers-1.4.328.0/include
-- Found XKB: /nix/store/yl2zgiqvwxf8ann2nfqvzwv4xj01cv8h-libxkbcommon-1.11.0/lib/libxkbcommon.so (found suitable version "1>
CMake Warning at /nix/store/cqwvfg776qvsy5lf8r8i6agislip69a6-qtbase-6.10.1/lib/cmake/Qt6/QtPublicDependencyHelpers.cmake:335>
  This project is using headers of the GuiPrivate module and will therefore
  be tied to this specific Qt module build version.  Running this project
  against other versions of the Qt modules may crash at any arbitrary point.
  This is not a bug, but a result of using Qt internals.  You have been
  warned!

  You can disable this warning by setting QT_NO_PRIVATE_MODULE_WARNING to ON.
Call Stack (most recent call first):
  /nix/store/cqwvfg776qvsy5lf8r8i6agislip69a6-qtbase-6.10.1/lib/cmake/Qt6GuiPrivate/Qt6GuiPrivateConfig.cmake:48 (_qt_intern>
  /nix/store/cqwvfg776qvsy5lf8r8i6agislip69a6-qtbase-6.10.1/lib/cmake/Qt6/Qt6Config.cmake:237 (find_package)
  cmake/external/qt/package.cmake:77 (find_package)
  CMakeLists.txt:48 (include)


CMake Warning at /nix/store/cqwvfg776qvsy5lf8r8i6agislip69a6-qtbase-6.10.1/lib/cmake/Qt6/QtPublicDependencyHelpers.cmake:335>
  This project is using headers of the WidgetsPrivate module and will
  therefore be tied to this specific Qt module build version.  Running this
  project against other versions of the Qt modules may crash at any arbitrary
  point.  This is not a bug, but a result of using Qt internals.  You have
  been warned!

  You can disable this warning by setting QT_NO_PRIVATE_MODULE_WARNING to ON.
Call Stack (most recent call first):
  /nix/store/cqwvfg776qvsy5lf8r8i6agislip69a6-qtbase-6.10.1/lib/cmake/Qt6WidgetsPrivate/Qt6WidgetsPrivateConfig.cmake:48 (_q>
  /nix/store/cqwvfg776qvsy5lf8r8i6agislip69a6-qtbase-6.10.1/lib/cmake/Qt6/Qt6Config.cmake:237 (find_package)
  cmake/external/qt/package.cmake:77 (find_package)
  CMakeLists.txt:48 (include)

...skipping...
    9 | #include <zip.h>
      |          ^~~~~~~
compilation terminated.
[1009/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/emoji_interactions.cpp.o
[1010/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/emoji_sets_manager.cpp.o
[1011/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/calls_call.cpp.o
[1012/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/emoji_keywords.cpp.o
[1013/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/share_message_phrase_factory.cpp.o
[1014/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/calls_box_controller.cpp.o
[1015/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/group/calls_group_members.cpp.o
[1016/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/emoji_suggestions_widget.cpp.o
[1017/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/calls_panel.cpp.o
[1018/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/group/calls_group_call.cpp.o
[1019/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/boxes/star_gift_auction_box.cpp.o
/build/source/Telegram/SourceFiles/boxes/star_gift_auction_box.cpp: In function 'TextWithEntities Ui::ActiveAuctionsTitle(co>
/build/source/Telegram/SourceFiles/boxes/star_gift_auction_box.cpp:1826:25: warning: loop variable 'auction' creates a copy >
 1826 |         for (const auto auction : list | ranges::views::take(3)) {
      |                         ^~~~~~~
/build/source/Telegram/SourceFiles/boxes/star_gift_auction_box.cpp:1826:25: note: use reference type to prevent copying
 1826 |         for (const auto auction : list | ranges::views::take(3)) {
      |                         ^~~~~~~
      |                         &
/build/source/Telegram/SourceFiles/boxes/star_gift_auction_box.cpp: In function 'Ui::ManyAuctionsState Ui::ActiveAuctionsSta>
/build/source/Telegram/SourceFiles/boxes/star_gift_auction_box.cpp:1854:25: warning: loop variable 'auction' creates a copy >
 1854 |         for (const auto auction : list) {
      |                         ^~~~~~~
/build/source/Telegram/SourceFiles/boxes/star_gift_auction_box.cpp:1854:25: note: use reference type to prevent copying
 1854 |         for (const auto auction : list) {
      |                         ^~~~~~~
      |                         &
/build/source/Telegram/SourceFiles/boxes/star_gift_auction_box.cpp: In function 'Fn<void()> Ui::ActiveAuctionsCallback(gsl::>
/build/source/Telegram/SourceFiles/boxes/star_gift_auction_box.cpp:2039:25: warning: loop variable 'auction' creates a copy >
 2039 |         for (const auto auction : list) {
      |                         ^~~~~~~
/build/source/Telegram/SourceFiles/boxes/star_gift_auction_box.cpp:2039:25: note: use reference type to prevent copying
 2039 |         for (const auto auction : list) {
      |                         ^~~~~~~
      |                         &
[1020/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/calls_top_bar.cpp.o
[1021/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/calls_instance.cpp.o
[1022/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/gifs_list_widget.cpp.o
[1023/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/emoji_list_widget.cpp.o
[1024/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/field_autocomplete.cpp.o
/build/source/Telegram/SourceFiles/chat_helpers/field_autocomplete.cpp: In member function 'void ChatHelpers::FieldAutocompl>
/build/source/Telegram/SourceFiles/chat_helpers/field_autocomplete.cpp:502:41: warning: loop variable 'user' creates a copy >
  502 |                         for (const auto user : _chat->lastAuthors) {
      |                                         ^~~~
/build/source/Telegram/SourceFiles/chat_helpers/field_autocomplete.cpp:502:41: note: use reference type to prevent copying
  502 |                         for (const auto user : _chat->lastAuthors) {
      |                                         ^~~~
      |                                         &
/build/source/Telegram/SourceFiles/chat_helpers/field_autocomplete.cpp:533:49: warning: loop variable 'user' creates a copy >
  533 |                                 for (const auto user : _channel->mgInfo->lastParticipants) {
      |                                                 ^~~~
/build/source/Telegram/SourceFiles/chat_helpers/field_autocomplete.cpp:533:49: note: use reference type to prevent copying
  533 |                                 for (const auto user : _channel->mgInfo->lastParticipants) {
      |                                                 ^~~~
      |                                                 &
[1025/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/message_field.cpp.o
[1026/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/calls/group/calls_group_panel.cpp.o
[1027/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/boxes/star_gift_box.cpp.o
/build/source/Telegram/SourceFiles/boxes/star_gift_box.cpp: In lambda function:
/build/source/Telegram/SourceFiles/boxes/star_gift_box.cpp:2501:41: warning: loop variable 'user' creates a copy from type '>
 2501 |                         for (const auto user : usersWithBirthdays) {
      |                                         ^~~~
/build/source/Telegram/SourceFiles/boxes/star_gift_box.cpp:2501:41: note: use reference type to prevent copying
 2501 |                         for (const auto user : usersWithBirthdays) {
      |                                         ^~~~
      |                                         &
ninja: build stopped: subcommand failed.
```
- system: `"x86_64-linux"`
 - host os: `Linux 6.18.9, NixOS, 25.11 (Xantusia), 25.11.20260311.0590cd3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/99f9ksfwybf3naavcfs42wjyssqiliq5-source`
