From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.beets: 2.6.2 -> 2.7.1
Date: Mon, 09 Mar 2026 01:13:06 +0000
Message-ID: <497752.c4020490968@nixpkgs.nixlore.dev>
In-Reply-To: <497752@nixpkgs.nixlore.dev>
References: <497752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497752#issuecomment-4020490968
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497752`
Commit: `41420cfa3dd0e1d6f2f8f5f4808aae4ed176bd58`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.beetcamp
- python313Packages.beetcamp.dist

  :white_check_mark: 11 packages built:

- beets (python313Packages.beets)
- beets-minimal (python313Packages.beets-minimal)
- beets-minimal.dist (python313Packages.beets-minimal.dist)
- beets.dist (python313Packages.beets.dist)
- python313Packages.beets-alternatives
- python313Packages.beets-alternatives.dist
- python313Packages.beets-audible
- python313Packages.beets-audible.dist
- redlist
- redlist.dist
- supergee

---

Error logs: `x86_64-linux`

python313Packages.beetcamp
<pre>FAILED tests/test_jsons.py::test_bandcamp_json[artist_mess] - multimethod.DispatchError: Function &lt;code object _ at 0x7fff6a312430, file ...
FAILED tests/test_jsons.py::test_bandcamp_json[compilation] - multimethod.DispatchError: Function &lt;code object _ at 0x7fff6a312430, file ...
FAILED tests/test_jsons.py::test_bandcamp_json[description_meta] - multimethod.DispatchError: Function &lt;code object _ at 0x7fff6a312430, file ...
FAILED tests/test_jsons.py::test_bandcamp_json[edge_cases] - multimethod.DispatchError: Function &lt;code object _ at 0x7fff6a312430, file ...
FAILED tests/test_jsons.py::test_bandcamp_json[ep] - multimethod.DispatchError: Function &lt;code object _ at 0x7fff6a312430, file ...
FAILED tests/test_jsons.py::test_bandcamp_json[hex002] - multimethod.DispatchError: Function &lt;code object _ at 0x7fff6a312430, file ...
FAILED tests/test_jsons.py::test_bandcamp_json[hex008] - multimethod.DispatchError: Function &lt;code object _ at 0x7fff6a312430, file ...
FAILED tests/test_jsons.py::test_bandcamp_json[issue-18] - multimethod.DispatchError: Function &lt;code object _ at 0x7fff6a312430, file ...
FAILED tests/test_jsons.py::test_bandcamp_json[media_with_track_alts_in_desc] - multimethod.DispatchError: Function &lt;code object _ at 0x7fff6a312430, file ...
FAILED tests/test_jsons.py::test_bandcamp_json[remix_artists] - multimethod.DispatchError: Function &lt;code object _ at 0x7fff6a312430, file ...
FAILED tests/test_jsons.py::test_bandcamp_json[remix_without_brackets] - multimethod.DispatchError: Function &lt;code object _ at 0x7fff6a312430, file ...
FAILED tests/test_jsons.py::test_bandcamp_json[rr2] - multimethod.DispatchError: Function &lt;code object _ at 0x7fff6a312430, file ...
FAILED tests/test_jsons.py::test_bandcamp_json[single_only_track_name] - multimethod.DispatchError: (&#x27;to_hashable: 2 methods found&#x27;, (&lt;class &#x27;beets....
FAILED tests/test_jsons.py::test_bandcamp_json[single_with_remixes] - multimethod.DispatchError: Function &lt;code object _ at 0x7fff6a312430, file ...
FAILED tests/test_jsons.py::test_bandcamp_json[track_alt_edge_case] - multimethod.DispatchError: Function &lt;code object _ at 0x7fff6a312430, file ...
FAILED tests/test_plugin.py::test_album_for_id[album-Vinyl] - multimethod.DispatchError: (&#x27;to_hashable: 2 methods found&#x27;, (&lt;class &#x27;beets....
FAILED tests/test_plugin.py::test_album_for_id[album-CD] - multimethod.DispatchError: (&#x27;to_hashable: 2 methods found&#x27;, (&lt;class &#x27;beets....
FAILED tests/test_plugin.py::test_album_for_id[album-] - multimethod.DispatchError: (&#x27;to_hashable: 2 methods found&#x27;, (&lt;class &#x27;beets....
FAILED tests/test_plugin.py::test_candidates[album] - multimethod.DispatchError: Function &lt;code object _ at 0x7fff6a312430, file ...
===== 23 failed, 348 passed, 1 skipped, 1 deselected, 43 warnings in 2.28s =====</pre>
