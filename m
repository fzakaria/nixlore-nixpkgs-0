From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnbd: remove unused fuse
Date: Mon, 20 Jul 2026 11:42:01 +0000
Message-ID: <543809.c5021835387@nixpkgs.nixlore.dev>
In-Reply-To: <543809@nixpkgs.nixlore.dev>
References: <543809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543809#issuecomment-5021835387
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543809`
Commit: `7f9d0310c08c549c750f16994e8221df3b81981a`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- ceph (ceph-client, ceph-dev, libceph)
- ceph-csi
- qemu_full
- sambaFull (samba4Full)

  :white_check_mark: 12 packages built:

- fio
- kdiskmark
- libnbd
- nbdkit
- ocamlPackages.nbd
- ocamlPackages_latest.nbd
- poke
- python313Packages.libnbd
- python314Packages.libnbd
- virt-v2v
- virtnbdbackup
- xfstests

---

ceph
<pre>make[2]: *** Waiting for unfinished jobs....
In file included from /nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/set:64,
                 from /build/ceph-20.2.2.tar.gz-patched/src/include/encoding.h:18,
                 from /build/ceph-20.2.2.tar.gz-patched/src/include/uuid.h:9,
                 from /build/ceph-20.2.2.tar.gz-patched/src/include/types.h:21,
                 from /build/ceph-20.2.2.tar.gz-patched/src/common/ceph_crypto.h:10,
                 from /build/ceph-20.2.2.tar.gz-patched/src/rgw/rgw_rest_s3.cc:11:
In member function &#x27;std::_Rb_tree&lt;_Key, _Val, _KeyOfValue, _Compare, _Alloc&gt;::_Base_ptr std::_Rb_tree&lt;_Key, _Val, _KeyOfValue, _Compare, _Alloc&gt;::_M_begin() const [with _Key = std::__cxx11::basic_string&lt;char&gt;; _Val = std::pair&lt;const std::__cxx11::basic_string&lt;char&gt;, rgw_sync_policy_group&gt;; _KeyOfValue = std::_Select1st&lt;std::pair&lt;const std::__cxx11::basic_string&lt;char&gt;, rgw_sync_policy_group&gt; &gt;; _Compare = std::less&lt;std::__cxx11::basic_string&lt;char&gt; &gt;; _Alloc = std::allocator&lt;std::pair&lt;const std::__cxx11::basic_string&lt;char&gt;, rgw_sync_policy_group&gt; &gt;]&#x27;,
    inlined from &#x27;std::_Rb_tree&lt;_Key, _Val, _KeyOfValue, _Compare, _Alloc&gt;::iterator std::_Rb_tree&lt;_Key, _Val, _KeyOfValue, _Compare, _Alloc&gt;::find(const _Key&amp;) [with _Key = std::__cxx11::basic_string&lt;char&gt;; _Val = std::pair&lt;const std::__cxx11::basic_string&lt;char&gt;, rgw_sync_policy_group&gt;; _KeyOfValue = std::_Select1st&lt;std::pair&lt;const std::__cxx11::basic_string&lt;char&gt;, rgw_sync_policy_group&gt; &gt;; _Compare = std::less&lt;std::__cxx11::basic_string&lt;char&gt; &gt;; _Alloc = std::allocator&lt;std::pair&lt;const std::__cxx11::basic_string&lt;char&gt;, rgw_sync_policy_group&gt; &gt;]&#x27; at /nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/bits/stl_tree.h:3152:16,
    inlined from &#x27;std::map&lt;_Key, _Tp, _Compare, _Alloc&gt;::iterator std::map&lt;_Key, _Tp, _Compare, _Alloc&gt;::find(const key_type&amp;) [with _Key = std::__cxx11::basic_string&lt;char&gt;; _Tp = rgw_sync_policy_group; _Compare = std::less&lt;std::__cxx11::basic_string&lt;char&gt; &gt;; _Alloc = std::allocator&lt;std::pair&lt;const std::__cxx11::basic_string&lt;char&gt;, rgw_sync_policy_group&gt; &gt;]&#x27; at /nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/bits/stl_map.h:1260:25,
    inlined from &#x27;virtual void RGWGetBucketReplication_ObjStore_S3::send_response_data()&#x27; at /build/ceph-20.2.2.tar.gz-patched/src/rgw/rgw_rest_s3.cc:1560:36:
/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/include/c++/15.2.0/bits/stl_tree.h:1378:40: warning: &#x27;*(const std::_Rb_tree&lt;std::__cxx11::basic_string&lt;char, std::char_traits&lt;char&gt;, std::allocator&lt;char&gt; &gt;, std::pair&lt;const std::__cxx11::basic_string&lt;char, std::char_traits&lt;char&gt;, std::allocator&lt;char&gt; &gt;, rgw_sync_policy_group&gt;, std::_Select1st&lt;std::pair&lt;const std::__cxx11::basic_string&lt;char, std::char_traits&lt;char&gt;, std::allocator&lt;char&gt; &gt;, rgw_sync_policy_group&gt; &gt;, std::less&lt;std::__cxx11::basic_string&lt;char, std::char_traits&lt;char&gt;, std::allocator&lt;char&gt; &gt; &gt;, std::allocator&lt;std::pair&lt;const std::__cxx11::basic_string&lt;char, std::char_traits&lt;char&gt;, std::allocator&lt;char&gt; &gt;, rgw_sync_policy_group&gt; &gt; &gt;*)((char*)&amp;policy + offsetof(std::optional&lt;rgw_sync_policy_info&gt;,std::optional&lt;rgw_sync_policy_info&gt;::&lt;unnamed&gt;.std::_Optional_base&lt;rgw_sync_policy_info, false, false&gt;::_M_payload.std::_Optional_payload&lt;rgw_sync_policy_info, false, false, false&gt;::&lt;unnamed&gt;.std::_Optional_payload&lt;rgw_sync_policy_info, true, false, false&gt;::&lt;unnamed&gt;.std::_Optional_payload_base&lt;rgw_sync_policy_info&gt;::_M_payload)).std::_Rb_tree&lt;std::__cxx11::basic_string&lt;char&gt;, std::pair&lt;const std::__cxx11::basic_string&lt;char&gt;, rgw_sync_policy_group&gt;, std::_Select1st&lt;std::pair&lt;const std::__cxx11::basic_string&lt;char&gt;, rgw_sync_policy_group&gt; &gt;, std::less&lt;std::__cxx11::basic_string&lt;char&gt; &gt;, std::allocator&lt;std::pair&lt;const std::__cxx11::basic_string&lt;char&gt;, rgw_sync_policy_group&gt; &gt; &gt;::_M_impl.std::_Rb_tree&lt;std::__cxx11::basic_string&lt;char&gt;, std::pair&lt;const std::__cxx11::basic_string&lt;char&gt;, rgw_sync_policy_group&gt;, std::_Select1st&lt;std::pair&lt;const std::__cxx11::basic_string&lt;char&gt;, rgw_sync_policy_group&gt; &gt;, std::less&lt;std::__cxx11::basic_string&lt;char&gt; &gt;, std::allocator&lt;std::pair&lt;const std::__cxx11::basic_string&lt;char&gt;, rgw_sync_policy_group&gt; &gt; &gt;::_Rb_tree_impl&lt;std::less&lt;std::__cxx11::basic_string&lt;char&gt; &gt;, true&gt;::std::_Rb_tree_header.std::_Rb_tree_header::_M_header.std::_Rb_tree_node_base::_M_parent&#x27; may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
 1378 |       { return this-&gt;_M_impl._M_header._M_parent; }
      |                                        ^~~~~~~~~
/build/ceph-20.2.2.tar.gz-patched/src/rgw/rgw_rest_s3.cc: In member function &#x27;virtual void RGWGetBucketReplication_ObjStore_S3::send_response_data()&#x27;:
/build/ceph-20.2.2.tar.gz-patched/src/rgw/rgw_rest_s3.cc:1558:10: note: &#x27;policy&#x27; declared here
 1558 |     auto policy = s-&gt;bucket-&gt;get_info().sync_policy;
      |          ^~~~~~
make[1]: *** [CMakeFiles/Makefile2:10889: src/rgw/CMakeFiles/rgw_common.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
