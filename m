From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stockfish: 18.0 -> 19.0
Date: Sat, 10 Oct 2026 06:43:32 +0000
Message-ID: <572366.c6094765228@nixpkgs.nixlore.dev>
In-Reply-To: <572366@nixpkgs.nixlore.dev>
References: <572366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572366#issuecomment-6094765228
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.. I didn't know there are python package.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 572366`
Commit: `6bb365f18b3c7b4df4384c060c880a94dbb95459`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python314Packages.stockfish
- python313Packages.stockfish

  ✅ 2 packages built:

- stockfish
- uchess

---

python314Packages.stockfish
<pre>        major_version = stockfish.get_stockfish_major_version()
&gt;       assert isinstance(major_version, int) and 8 &lt;= major_version &lt;= 18
E       assert (True and 19 &lt;= 18)
E        +  where True = isinstance(19, int)

tests/stockfish/test_models.py:1423: AssertionError
=========================== short test summary info ============================
FAILED tests/stockfish/test_models.py::TestStockfish::test_get_best_move_not_first_move - AssertionError: assert &#x27;b1c3&#x27; in (&#x27;d2d4&#x27;, &#x27;g1f3&#x27;)
FAILED tests/stockfish/test_models.py::TestStockfish::test_get_best_move_time_not_first_move - AssertionError: assert &#x27;b1c3&#x27; in (&#x27;d2d4&#x27;, &#x27;g1f3&#x27;)
FAILED tests/stockfish/test_models.py::TestStockfish::test_get_best_move_wrong_position - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1-moves0-False] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR b KQkq - 0 1-moves1-True] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR b KQkq - 0 1-moves3-False] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR b KQkq - 0 1-moves4-False] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[r1bqk2r/pppp1ppp/8/8/1b2n3/2N5/PPP2PPP/R1BQK2R w Qkq - 0 1-moves5-False] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[r1bqk2r/pppp1ppp/8/8/1b2n3/2N5/PPP2PPP/R1BQK2R w Qkq - 0 1-moves6-True] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_will_move_be_a_capture - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_set_stockfish_version - assert (True and 19 &lt;= 18)
FAILED tests/stockfish/test_models.py::TestStockfish::test_get_stockfish_major_version - assert (True and 19 &lt;= 18)
=========== 12 failed, 145 passed, 2 deselected in 139.47s (0:02:19) ===========</pre>

python313Packages.stockfish
<pre>    def test_get_stockfish_major_version(self, stockfish: Stockfish):
        major_version = stockfish.get_stockfish_major_version()
&gt;       assert isinstance(major_version, int) and 8 &lt;= major_version &lt;= 18
E       assert (True and 19 &lt;= 18)
E        +  where True = isinstance(19, int)

tests/stockfish/test_models.py:1423: AssertionError
=========================== short test summary info ============================
FAILED tests/stockfish/test_models.py::TestStockfish::test_get_best_move_not_first_move - AssertionError: assert &#x27;b1c3&#x27; in (&#x27;d2d4&#x27;, &#x27;g1f3&#x27;)
FAILED tests/stockfish/test_models.py::TestStockfish::test_get_best_move_wrong_position - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1-moves0-False] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR b KQkq - 0 1-moves1-True] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR b KQkq - 0 1-moves3-False] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR b KQkq - 0 1-moves4-False] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[r1bqk2r/pppp1ppp/8/8/1b2n3/2N5/PPP2PPP/R1BQK2R w Qkq - 0 1-moves5-False] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[r1bqk2r/pppp1ppp/8/8/1b2n3/2N5/PPP2PPP/R1BQK2R w Qkq - 0 1-moves6-True] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_will_move_be_a_capture - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_set_stockfish_version - assert (True and 19 &lt;= 18)
FAILED tests/stockfish/test_models.py::TestStockfish::test_get_stockfish_major_version - assert (True and 19 &lt;= 18)
=========== 11 failed, 146 passed, 2 deselected in 145.84s (0:02:25) ===========</pre>

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- python314Packages.stockfish
- python313Packages.stockfish

  ✅ 2 packages built:

- stockfish
- uchess

---

python314Packages.stockfish
<pre>        major_version = stockfish.get_stockfish_major_version()
&gt;       assert isinstance(major_version, int) and 8 &lt;= major_version &lt;= 18
E       assert (True and 19 &lt;= 18)
E        +  where True = isinstance(19, int)

tests/stockfish/test_models.py:1423: AssertionError
=========================== short test summary info ============================
FAILED tests/stockfish/test_models.py::TestStockfish::test_get_best_move_not_first_move - AssertionError: assert &#x27;b1c3&#x27; in (&#x27;d2d4&#x27;, &#x27;g1f3&#x27;)
FAILED tests/stockfish/test_models.py::TestStockfish::test_get_best_move_time_not_first_move - AssertionError: assert &#x27;b1c3&#x27; in (&#x27;d2d4&#x27;, &#x27;g1f3&#x27;)
FAILED tests/stockfish/test_models.py::TestStockfish::test_get_best_move_wrong_position - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1-moves0-False] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR b KQkq - 0 1-moves1-True] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR b KQkq - 0 1-moves3-False] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR b KQkq - 0 1-moves4-False] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[r1bqk2r/pppp1ppp/8/8/1b2n3/2N5/PPP2PPP/R1BQK2R w Qkq - 0 1-moves5-False] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[r1bqk2r/pppp1ppp/8/8/1b2n3/2N5/PPP2PPP/R1BQK2R w Qkq - 0 1-moves6-True] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_will_move_be_a_capture - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_set_stockfish_version - assert (True and 19 &lt;= 18)
FAILED tests/stockfish/test_models.py::TestStockfish::test_get_stockfish_major_version - assert (True and 19 &lt;= 18)
=========== 12 failed, 145 passed, 2 deselected in 123.00s (0:02:03) ===========</pre>

python313Packages.stockfish
<pre>    def test_get_stockfish_major_version(self, stockfish: Stockfish):
        major_version = stockfish.get_stockfish_major_version()
&gt;       assert isinstance(major_version, int) and 8 &lt;= major_version &lt;= 18
E       assert (True and 19 &lt;= 18)
E        +  where True = isinstance(19, int)

tests/stockfish/test_models.py:1423: AssertionError
=========================== short test summary info ============================
FAILED tests/stockfish/test_models.py::TestStockfish::test_get_best_move_not_first_move - AssertionError: assert &#x27;b1c3&#x27; in (&#x27;d2d4&#x27;, &#x27;g1f3&#x27;)
FAILED tests/stockfish/test_models.py::TestStockfish::test_get_best_move_wrong_position - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1-moves0-False] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR b KQkq - 0 1-moves1-True] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR b KQkq - 0 1-moves3-False] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR b KQkq - 0 1-moves4-False] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[r1bqk2r/pppp1ppp/8/8/1b2n3/2N5/PPP2PPP/R1BQK2R w Qkq - 0 1-moves5-False] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[r1bqk2r/pppp1ppp/8/8/1b2n3/2N5/PPP2PPP/R1BQK2R w Qkq - 0 1-moves6-True] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_will_move_be_a_capture - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_set_stockfish_version - assert (True and 19 &lt;= 18)
FAILED tests/stockfish/test_models.py::TestStockfish::test_get_stockfish_major_version - assert (True and 19 &lt;= 18)
=========== 11 failed, 146 passed, 2 deselected in 128.25s (0:02:08) ===========</pre>

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- python313Packages.stockfish
- python314Packages.stockfish

  ✅ 2 packages built:

- stockfish
- uchess

---

python313Packages.stockfish
<pre>    def test_get_stockfish_major_version(self, stockfish: Stockfish):
        major_version = stockfish.get_stockfish_major_version()
&gt;       assert isinstance(major_version, int) and 8 &lt;= major_version &lt;= 18
E       assert (True and 19 &lt;= 18)
E        +  where True = isinstance(19, int)

tests/stockfish/test_models.py:1423: AssertionError
=========================== short test summary info ============================
FAILED tests/stockfish/test_models.py::TestStockfish::test_get_best_move_not_first_move - AssertionError: assert &#x27;b1c3&#x27; in (&#x27;d2d4&#x27;, &#x27;g1f3&#x27;)
FAILED tests/stockfish/test_models.py::TestStockfish::test_get_best_move_wrong_position - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1-moves0-False] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR b KQkq - 0 1-moves1-True] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR b KQkq - 0 1-moves3-False] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR b KQkq - 0 1-moves4-False] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[r1bqk2r/pppp1ppp/8/8/1b2n3/2N5/PPP2PPP/R1BQK2R w Qkq - 0 1-moves5-False] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[r1bqk2r/pppp1ppp/8/8/1b2n3/2N5/PPP2PPP/R1BQK2R w Qkq - 0 1-moves6-True] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_will_move_be_a_capture - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_set_stockfish_version - assert (True and 19 &lt;= 18)
FAILED tests/stockfish/test_models.py::TestStockfish::test_get_stockfish_major_version - assert (True and 19 &lt;= 18)
=========== 11 failed, 146 passed, 2 deselected in 184.44s (0:03:04) ===========</pre>

python314Packages.stockfish
<pre>    def test_get_stockfish_major_version(self, stockfish: Stockfish):
        major_version = stockfish.get_stockfish_major_version()
&gt;       assert isinstance(major_version, int) and 8 &lt;= major_version &lt;= 18
E       assert (True and 19 &lt;= 18)
E        +  where True = isinstance(19, int)

tests/stockfish/test_models.py:1423: AssertionError
=========================== short test summary info ============================
FAILED tests/stockfish/test_models.py::TestStockfish::test_get_best_move_not_first_move - AssertionError: assert &#x27;b1c3&#x27; in (&#x27;d2d4&#x27;, &#x27;g1f3&#x27;)
FAILED tests/stockfish/test_models.py::TestStockfish::test_get_best_move_wrong_position - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1-moves0-False] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR b KQkq - 0 1-moves1-True] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR b KQkq - 0 1-moves3-False] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR b KQkq - 0 1-moves4-False] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[r1bqk2r/pppp1ppp/8/8/1b2n3/2N5/PPP2PPP/R1BQK2R w Qkq - 0 1-moves5-False] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_make_moves_raises_error[r1bqk2r/pppp1ppp/8/8/1b2n3/2N5/PPP2PPP/R1BQK2R w Qkq - 0 1-moves6-True] - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_will_move_be_a_capture - stockfish.types.StockfishException: The Stockfish process has crashed
FAILED tests/stockfish/test_models.py::TestStockfish::test_set_stockfish_version - assert (True and 19 &lt;= 18)
FAILED tests/stockfish/test_models.py::TestStockfish::test_get_stockfish_major_version - assert (True and 19 &lt;= 18)
=========== 11 failed, 146 passed, 2 deselected in 183.64s (0:03:03) ===========</pre>
