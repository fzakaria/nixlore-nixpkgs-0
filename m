From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tidalapi: 0.8.6 -> 0.8.8
Date: Sat, 18 Oct 2025 22:53:22 +0000
Message-ID: <452881.c3419025596@nixpkgs.nixlore.dev>
In-Reply-To: <452881@nixpkgs.nixlore.dev>
References: <452881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452881#issuecomment-3419025596
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452881`
Commit: [`b061d5ca060b215358963c4490f6c53ca5bf2f4e`](https://github.com/NixOS/nixpkgs/commit/b061d5ca060b215358963c4490f6c53ca5bf2f4e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b061d5ca060b215358963c4490f6c53ca5bf2f4e..pull/452881/head))
Merge: [`7baba6e05b278f67470e75e367546ea1d87872fb`](https://github.com/NixOS/nixpkgs/commit/7baba6e05b278f67470e75e367546ea1d87872fb)

Logs: https://github.com/drawbu/nixpkgs-review-gha/actions/runs/18621807128

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- mopidy-tidal
- mopidy-tidal.dist

  :white_check_mark: 8 packages built:

- high-tide
- python312Packages.tidalapi
- python312Packages.tidalapi.dist
- python313Packages.tidalapi
- python313Packages.tidalapi.dist
- tauon
- tauon.dist
- tests.pkgs-lib

---

Error logs: `x86_64-linux`

mopidy-tidal
<pre>&gt;       assert tpp.as_list() == [
            Ref(name=&quot;Playlist-101&quot;, type=&quot;playlist&quot;, uri=&quot;tidal:playlist:101&quot;),
            Ref(name=&quot;Playlist-2&quot;, type=&quot;playlist&quot;, uri=&quot;tidal:playlist:2&quot;),
            Ref(name=&quot;Playlist-222&quot;, type=&quot;playlist&quot;, uri=&quot;tidal:playlist:222&quot;),
        ]
E       AssertionError: assert [Ref(name=&#x27;Pl...laylist:101&#x27;)] == [Ref(name=&#x27;Pl...laylist:222&#x27;)]
E
E         Right contains 2 more items, first extra item: Ref(name=&#x27;Playlist-2&#x27;, type=&#x27;playlist&#x27;, uri=&#x27;tidal:playlist:2&#x27;)
E         Use -v to get more diff

tests/test_playlist.py:345: AssertionError
=============================== warnings summary ===============================
../../nix/store/rpdajwc9vgjpwjx42zcpisrpih81kdsf-mopidy-3.4.2/lib/python3.13/site-packages/mopidy/__init__.py:5
  /nix/store/rpdajwc9vgjpwjx42zcpisrpih81kdsf-mopidy-3.4.2/lib/python3.13/site-packages/mopidy/__init__.py:5: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
    import pkg_resources

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_playlist.py::test_playlist_sync_downtime - AssertionError: assert [Ref(name=&#x27;Pl...laylist:101&#x27;)] == [Ref(name=&#x27;Pl...la...
======= 1 failed, 177 passed, 10 xfailed, 8 xpassed, 1 warning in 2.17s ========</pre>

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- high-tide
- mopidy-tidal
- mopidy-tidal.dist
- python312Packages.tidalapi
- python312Packages.tidalapi.dist
- python313Packages.tidalapi
- python313Packages.tidalapi.dist
- tauon
- tauon.dist
- tests.pkgs-lib

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- mopidy-tidal
- mopidy-tidal.dist

  :white_check_mark: 5 packages built:

- python312Packages.tidalapi
- python312Packages.tidalapi.dist
- python313Packages.tidalapi
- python313Packages.tidalapi.dist
- tests.pkgs-lib

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- mopidy-tidal
- mopidy-tidal.dist
- python312Packages.tidalapi
- python312Packages.tidalapi.dist
- python313Packages.tidalapi
- python313Packages.tidalapi.dist
- tests.pkgs-lib

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452881`
Commit: [`b061d5ca060b215358963c4490f6c53ca5bf2f4e`](https://github.com/NixOS/nixpkgs/commit/b061d5ca060b215358963c4490f6c53ca5bf2f4e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b061d5ca060b215358963c4490f6c53ca5bf2f4e..pull/452881/head))
Merge: [`7baba6e05b278f67470e75e367546ea1d87872fb`](https://github.com/NixOS/nixpkgs/commit/7baba6e05b278f67470e75e367546ea1d87872fb)

Logs: https://github.com/drawbu/nixpkgs-review-gha/actions/runs/18621807128

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- high-tide
- mopidy-tidal
- mopidy-tidal.dist
- python312Packages.tidalapi
- python312Packages.tidalapi.dist
- python313Packages.tidalapi
- python313Packages.tidalapi.dist
- tauon
- tauon.dist
- tests.pkgs-lib

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- high-tide
- mopidy-tidal
- mopidy-tidal.dist
- python312Packages.tidalapi
- python312Packages.tidalapi.dist
- python313Packages.tidalapi
- python313Packages.tidalapi.dist
- tauon
- tauon.dist
- tests.pkgs-lib

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- mopidy-tidal
- mopidy-tidal.dist

  :white_check_mark: 5 packages built:

- python312Packages.tidalapi
- python312Packages.tidalapi.dist
- python313Packages.tidalapi
- python313Packages.tidalapi.dist
- tests.pkgs-lib

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- mopidy-tidal
- mopidy-tidal.dist
- python312Packages.tidalapi
- python312Packages.tidalapi.dist
- python313Packages.tidalapi
- python313Packages.tidalapi.dist
- tests.pkgs-lib
