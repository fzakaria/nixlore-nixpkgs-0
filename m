From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyeffects: 8.1.6 -> 8.1.8
Date: Fri, 03 Apr 2026 15:15:24 +0000
Message-ID: <506206.c4183899144@nixpkgs.nixlore.dev>
In-Reply-To: <506206@nixpkgs.nixlore.dev>
References: <506206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506206#issuecomment-4183899144
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to build currently, not sure why yet.
Here is the relevant logs:
```
FAILED: [code=1] src/CMakeFiles/easyeffects.dir/compressor_preset.cpp.o 
/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/g++ -DENABLE_RNNOISE=1 -DKCOREADDONS_LIB -DQT_CONCURRENT_LIB -DQT_CORE_LIB ->
/build/source/src/compressor_preset.cpp:142:1: internal compiler error: Segmentation fault
  142 | }
      | ^
0x24bc4db diagnostic_context::diagnostic_impl(rich_location*, diagnostic_metadata const*, diagnostic_option_id, char const*, __va_list_tag (*) >
0xbd2989 gt_ggc_mx(dw_attr_struct&)
0xbd2989 gt_ggc_mx(dw_attr_struct&)
        ???:0
0xbd2c9f gt_ggc_mx_die_struct(void*) [clone .part.0]
        ???:0
0xbd2c9f gt_ggc_mx_die_struct(void*) [clone .part.0]
        ???:0
0xbd339c gt_ggc_mx_hash_table_decl_die_hasher_(void*)
        ???:0
0xcd07f5 ggc_mark_root_tab(ggc_root_tab const*)
        ???:0
0xcd0eb4 ggc_mark_roots()
        ???:0
0xae58c8 ggc_collect(ggc_collect)
        ???:0
Please submit a full bug report, with preprocessed source (by using -freport-bug).
Please include the complete backtrace with any bug report.
See <https://gcc.gnu.org/bugs/> for instructions.
```
