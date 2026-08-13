From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: fix build with FFmpeg 9
Date: Thu, 13 Aug 2026 21:00:39 +0000
Message-ID: <552299.c5286336254@nixpkgs.nixlore.dev>
In-Reply-To: <552299@nixpkgs.nixlore.dev>
References: <552299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552299#issuecomment-5286336254
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552299 --checkout base`
Commit: `2270143faeb4144e6d6340f1abe4735847701777`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- rpcs3

---

rpcs3
<pre>[ 88%] Building CXX object rpcs3/rpcs3qt/CMakeFiles/rpcs3_ui.dir/qt_utils.cpp.o
[ 88%] Building CXX object rpcs3/rpcs3qt/CMakeFiles/rpcs3_ui.dir/qt_video_source.cpp.o
[ 88%] Building CXX object rpcs3/rpcs3qt/CMakeFiles/rpcs3_ui.dir/raw_mouse_settings_dialog.cpp.o
[ 88%] Building CXX object rpcs3/rpcs3qt/CMakeFiles/rpcs3_ui.dir/register_editor_dialog.cpp.o
[ 88%] Building CXX object rpcs3/rpcs3qt/CMakeFiles/rpcs3_ui.dir/recording_settings_dialog.cpp.o
[ 88%] Building CXX object rpcs3/rpcs3qt/CMakeFiles/rpcs3_ui.dir/recvmessage_dialog_frame.cpp.o
[ 89%] Building CXX object rpcs3/rpcs3qt/CMakeFiles/rpcs3_ui.dir/render_creator.cpp.o
[ 89%] Building CXX object rpcs3/rpcs3qt/CMakeFiles/rpcs3_ui.dir/rpcn_settings_dialog.cpp.o
[ 89%] Building CXX object rpcs3/rpcs3qt/CMakeFiles/rpcs3_ui.dir/rsx_debugger.cpp.o
[ 89%] Building CXX object rpcs3/rpcs3qt/CMakeFiles/rpcs3_ui.dir/save_data_dialog.cpp.o
/build/source/rpcs3/rpcs3qt/recording_settings_dialog.cpp: In function &#x27;std::vector&lt;const AVCodec*&gt; get_video_codecs(const AVOutputFormat*)&#x27;:
/build/source/rpcs3/rpcs3qt/recording_settings_dialog.cpp:34:29: error: &#x27;const AVCodec&#x27; {aka &#x27;const struct AVCodec&#x27;} has no member named &#x27;pix_fmts&#x27;
   34 |                 if (!codec-&gt;pix_fmts)
      |                             ^~~~~~~~
[ 89%] Building CXX object rpcs3/rpcs3qt/CMakeFiles/rpcs3_ui.dir/save_data_info_dialog.cpp.o
[ 89%] Building CXX object rpcs3/rpcs3qt/CMakeFiles/rpcs3_ui.dir/save_data_list_dialog.cpp.o
make[2]: *** [rpcs3/rpcs3qt/CMakeFiles/rpcs3_ui.dir/build.make:1336: rpcs3/rpcs3qt/CMakeFiles/rpcs3_ui.dir/recording_settings_dialog.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:1307: rpcs3/rpcs3qt/CMakeFiles/rpcs3_ui.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
