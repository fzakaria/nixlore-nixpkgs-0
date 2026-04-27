From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygame-ce: 2.5.6 -> 2.5.7
Date: Mon, 27 Apr 2026 10:46:18 +0000
Message-ID: <513890.c4326312072@nixpkgs.nixlore.dev>
In-Reply-To: <513890@nixpkgs.nixlore.dev>
References: <513890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513890#issuecomment-4326312072
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513890`
Commit: [`44084017b1c81b9f3392c001ef9a538a348c459f`](https://github.com/NixOS/nixpkgs/commit/44084017b1c81b9f3392c001ef9a538a348c459f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/44084017b1c81b9f3392c001ef9a538a348c459f..pull/513890/head))
Merge: [`0a92ff0bae17a30c8323397bb42029051481dc85`](https://github.com/NixOS/nixpkgs/commit/0a92ff0bae17a30c8323397bb42029051481dc85)

Logs: https://github.com/lonerOrz/nixpkgs-review-gha/actions/runs/24987077680

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.pygame-gui
- python313Packages.pygame-gui.dist
- python314Packages.pygame-gui
- python314Packages.pygame-gui.dist
- python314Packages.pytmx
- python314Packages.pytmx.dist

  :white_check_mark: 24 packages built:

- brutalmaze
- brutalmaze.dist
- endgame-singularity
- endgame-singularity.dist
- frescobaldi
- frescobaldi.dist
- nodezator
- nodezator.dist
- python313Packages.pygame-ce
- python313Packages.pygame-ce.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.gym
- python314Packages.gym.dist
- python314Packages.napari
- python314Packages.napari.dist
- python314Packages.pyautogui
- python314Packages.pyautogui.dist
- python314Packages.pygame (python314Packages.pygame-ce)
- python314Packages.pygame.dist (python314Packages.pygame-ce.dist)
- python314Packages.pygetwindow
- python314Packages.pygetwindow.dist
- python314Packages.pyrect
- python314Packages.pyrect.dist

---

Error logs: `x86_64-linux`

python313Packages.pygame-gui
<pre>E                 Use -v to get more diff

tests/test_ui_manager.py:236: AssertionError
=========================== short test summary info ============================
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_on_hovered - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_on_unhovered - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_set_active - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_set_inactive - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_text_box_layout.py::TestTextBoxLayout::test_set_cursor_position - AssertionError: assert 17 == 18
FAILED tests/test_core/test_text/test_text_box_layout.py::TestTextBoxLayout::test_set_cursor_from_click_pos - AssertionError: assert 17 == 18
FAILED tests/test_core/test_text/test_text_box_layout_row.py::TestTextBoxLayoutRow::test_set_default_text_colour - assert Color(0, 239, 0, 255) == Color(0, 255, 0, 255)
FAILED tests/test_core/test_text/test_text_box_layout_row.py::TestTextBoxLayoutRow::test_clear - assert Color(239, 239, 239, 239) == Color(255, 255, 255, 255)
FAILED tests/test_core/test_text/test_text_line_chunk.py::TestTextLineChunkFTFont::test_split - AssertionError: assert 63 == 62
FAILED tests/test_core/test_text/test_text_line_chunk.py::TestTextLineChunkFTFont::test_split_index - AssertionError: assert 63 == 62
FAILED tests/test_elements/test_ui_label.py::TestUILabel::test_set_text - assert (&lt;Surface(57x30x32, global_alpha=255)&gt; is not None and 57 == 56)
FAILED tests/test_elements/test_ui_text_box.py::TestUITextBox::test_creation_grow_to_fit_width - assert (&lt;Surface(789x50x32, global_alpha=255)&gt; is not None and 789 == 808)
FAILED tests/test_elements/test_ui_text_entry_box.py::TestUITextEntryBox::test_creation_grow_to_fit_width - assert (&lt;Surface(788x50x32, global_alpha=255)&gt; is not None and 788 == 806)
FAILED tests/test_elements/test_ui_text_entry_line.py::TestUITextEntryLine::test_process_event_mouse_buttons - assert [3, 11] == [3, 10]
FAILED tests/test_ui_manager.py::TestUIManager::test_draw_ui - AssertionError: Colours not equal at: 62, 10
========== 15 failed, 1234 passed, 16 deselected in 97.18s (0:01:37) ===========</pre>

python314Packages.pygame-gui
<pre>E                 Use -v to get more diff

tests/test_ui_manager.py:236: AssertionError
=========================== short test summary info ============================
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_on_hovered - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_on_unhovered - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_set_active - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_set_inactive - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_text_box_layout.py::TestTextBoxLayout::test_set_cursor_position - AssertionError: assert 17 == 18
FAILED tests/test_core/test_text/test_text_box_layout.py::TestTextBoxLayout::test_set_cursor_from_click_pos - AssertionError: assert 17 == 18
FAILED tests/test_core/test_text/test_text_box_layout_row.py::TestTextBoxLayoutRow::test_set_default_text_colour - assert Color(0, 239, 0, 255) == Color(0, 255, 0, 255)
FAILED tests/test_core/test_text/test_text_box_layout_row.py::TestTextBoxLayoutRow::test_clear - assert Color(239, 239, 239, 239) == Color(255, 255, 255, 255)
FAILED tests/test_core/test_text/test_text_line_chunk.py::TestTextLineChunkFTFont::test_split - AssertionError: assert 63 == 62
FAILED tests/test_core/test_text/test_text_line_chunk.py::TestTextLineChunkFTFont::test_split_index - AssertionError: assert 63 == 62
FAILED tests/test_elements/test_ui_label.py::TestUILabel::test_set_text - assert (&lt;Surface(57x30x32, global_alpha=255)&gt; is not None and 57 == 56)
FAILED tests/test_elements/test_ui_text_box.py::TestUITextBox::test_creation_grow_to_fit_width - assert (&lt;Surface(789x50x32, global_alpha=255)&gt; is not None and 789 == 808)
FAILED tests/test_elements/test_ui_text_entry_box.py::TestUITextEntryBox::test_creation_grow_to_fit_width - assert (&lt;Surface(788x50x32, global_alpha=255)&gt; is not None and 788 == 806)
FAILED tests/test_elements/test_ui_text_entry_line.py::TestUITextEntryLine::test_process_event_mouse_buttons - assert [3, 11] == [3, 10]
FAILED tests/test_ui_manager.py::TestUIManager::test_draw_ui - AssertionError: Colours not equal at: 62, 10
========== 15 failed, 1234 passed, 16 deselected in 96.32s (0:01:36) ===========</pre>

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- python313Packages.pygame-gui
- python313Packages.pygame-gui.dist
- python314Packages.pygame-gui
- python314Packages.pygame-gui.dist
- python314Packages.pytmx
- python314Packages.pytmx.dist

  :white_check_mark: 24 packages built:

- brutalmaze
- brutalmaze.dist
- endgame-singularity
- endgame-singularity.dist
- frescobaldi
- frescobaldi.dist
- nodezator
- nodezator.dist
- python313Packages.pygame-ce
- python313Packages.pygame-ce.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.gym
- python314Packages.gym.dist
- python314Packages.napari
- python314Packages.napari.dist
- python314Packages.pyautogui
- python314Packages.pyautogui.dist
- python314Packages.pygame (python314Packages.pygame-ce)
- python314Packages.pygame.dist (python314Packages.pygame-ce.dist)
- python314Packages.pygetwindow
- python314Packages.pygetwindow.dist
- python314Packages.pyrect
- python314Packages.pyrect.dist

---

Error logs: `aarch64-linux`

python313Packages.pygame-gui
<pre>E                 Use -v to get more diff

tests/test_ui_manager.py:236: AssertionError
=========================== short test summary info ============================
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_on_hovered - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_on_unhovered - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_set_active - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_set_inactive - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_text_box_layout.py::TestTextBoxLayout::test_set_cursor_position - AssertionError: assert 17 == 18
FAILED tests/test_core/test_text/test_text_box_layout.py::TestTextBoxLayout::test_set_cursor_from_click_pos - AssertionError: assert 17 == 18
FAILED tests/test_core/test_text/test_text_box_layout_row.py::TestTextBoxLayoutRow::test_set_default_text_colour - assert Color(0, 239, 0, 255) == Color(0, 255, 0, 255)
FAILED tests/test_core/test_text/test_text_box_layout_row.py::TestTextBoxLayoutRow::test_clear - assert Color(239, 239, 239, 239) == Color(255, 255, 255, 255)
FAILED tests/test_core/test_text/test_text_line_chunk.py::TestTextLineChunkFTFont::test_split - AssertionError: assert 63 == 62
FAILED tests/test_core/test_text/test_text_line_chunk.py::TestTextLineChunkFTFont::test_split_index - AssertionError: assert 63 == 62
FAILED tests/test_elements/test_ui_label.py::TestUILabel::test_set_text - assert (&lt;Surface(57x30x32, global_alpha=255)&gt; is not None and 57 == 56)
FAILED tests/test_elements/test_ui_text_box.py::TestUITextBox::test_creation_grow_to_fit_width - assert (&lt;Surface(789x50x32, global_alpha=255)&gt; is not None and 789 == 808)
FAILED tests/test_elements/test_ui_text_entry_box.py::TestUITextEntryBox::test_creation_grow_to_fit_width - assert (&lt;Surface(788x50x32, global_alpha=255)&gt; is not None and 788 == 806)
FAILED tests/test_elements/test_ui_text_entry_line.py::TestUITextEntryLine::test_process_event_mouse_buttons - assert [3, 11] == [3, 10]
FAILED tests/test_ui_manager.py::TestUIManager::test_draw_ui - AssertionError: Colours not equal at: 62, 10
========== 15 failed, 1234 passed, 16 deselected in 69.71s (0:01:09) ===========</pre>

python314Packages.pygame-gui
<pre>E                 Use -v to get more diff

tests/test_ui_manager.py:236: AssertionError
=========================== short test summary info ============================
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_on_hovered - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_on_unhovered - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_set_active - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_set_inactive - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_text_box_layout.py::TestTextBoxLayout::test_set_cursor_position - AssertionError: assert 17 == 18
FAILED tests/test_core/test_text/test_text_box_layout.py::TestTextBoxLayout::test_set_cursor_from_click_pos - AssertionError: assert 17 == 18
FAILED tests/test_core/test_text/test_text_box_layout_row.py::TestTextBoxLayoutRow::test_set_default_text_colour - assert Color(0, 239, 0, 255) == Color(0, 255, 0, 255)
FAILED tests/test_core/test_text/test_text_box_layout_row.py::TestTextBoxLayoutRow::test_clear - assert Color(239, 239, 239, 239) == Color(255, 255, 255, 255)
FAILED tests/test_core/test_text/test_text_line_chunk.py::TestTextLineChunkFTFont::test_split - AssertionError: assert 63 == 62
FAILED tests/test_core/test_text/test_text_line_chunk.py::TestTextLineChunkFTFont::test_split_index - AssertionError: assert 63 == 62
FAILED tests/test_elements/test_ui_label.py::TestUILabel::test_set_text - assert (&lt;Surface(57x30x32, global_alpha=255)&gt; is not None and 57 == 56)
FAILED tests/test_elements/test_ui_text_box.py::TestUITextBox::test_creation_grow_to_fit_width - assert (&lt;Surface(789x50x32, global_alpha=255)&gt; is not None and 789 == 808)
FAILED tests/test_elements/test_ui_text_entry_box.py::TestUITextEntryBox::test_creation_grow_to_fit_width - assert (&lt;Surface(788x50x32, global_alpha=255)&gt; is not None and 788 == 806)
FAILED tests/test_elements/test_ui_text_entry_line.py::TestUITextEntryLine::test_process_event_mouse_buttons - assert [3, 11] == [3, 10]
FAILED tests/test_ui_manager.py::TestUIManager::test_draw_ui - AssertionError: Colours not equal at: 62, 10
========== 15 failed, 1234 passed, 16 deselected in 67.95s (0:01:07) ===========</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- python313Packages.pygame-gui
- python313Packages.pygame-gui.dist
- python314Packages.pygame-gui
- python314Packages.pygame-gui.dist
- python314Packages.pytmx
- python314Packages.pytmx.dist

  :white_check_mark: 16 packages built:

- endgame-singularity
- endgame-singularity.dist
- nodezator
- nodezator.dist
- python313Packages.pygame-ce
- python313Packages.pygame-ce.dist
- python314Packages.pettingzoo
- python314Packages.pettingzoo.dist
- python314Packages.pygame (python314Packages.pygame-ce)
- python314Packages.pygame.dist (python314Packages.pygame-ce.dist)
- python314Packages.pygetwindow
- python314Packages.pygetwindow.dist
- python314Packages.pyrect
- python314Packages.pyrect.dist
- python314Packages.tianshou
- python314Packages.tianshou.dist

---

Error logs: `x86_64-darwin`

python313Packages.pygame-gui
<pre>E
E                 Use -v to get more diff

tests/test_ui_manager.py:236: AssertionError
=========================== short test summary info ============================
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_on_hovered - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_on_unhovered - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_set_active - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_set_inactive - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_text_box_layout.py::TestTextBoxLayout::test_set_cursor_position - AssertionError: assert 17 == 18
FAILED tests/test_core/test_text/test_text_box_layout.py::TestTextBoxLayout::test_set_cursor_from_click_pos - AssertionError: assert 17 == 18
FAILED tests/test_core/test_text/test_text_box_layout_row.py::TestTextBoxLayoutRow::test_set_default_text_colour - assert Color(0, 239, 0, 255) == Color(0, 255, 0, 255)
FAILED tests/test_core/test_text/test_text_box_layout_row.py::TestTextBoxLayoutRow::test_clear - assert Color(239, 239, 239, 239) == Color(255, 255, 255, 255)
FAILED tests/test_core/test_text/test_text_line_chunk.py::TestTextLineChunkFTFont::test_split - AssertionError: assert 63 == 62
FAILED tests/test_core/test_text/test_text_line_chunk.py::TestTextLineChunkFTFont::test_split_index - AssertionError: assert 63 == 62
FAILED tests/test_elements/test_ui_label.py::TestUILabel::test_set_text - assert (&lt;Surface(57x30x32, global_alpha=255)&gt; is not None and 57 == 56)
FAILED tests/test_elements/test_ui_text_box.py::TestUITextBox::test_creation_grow_to_fit_width - assert (&lt;Surface(789x50x32, global_alpha=255)&gt; is not None and 789 == 808)
FAILED tests/test_elements/test_ui_text_entry_box.py::TestUITextEntryBox::test_creation_grow_to_fit_width - assert (&lt;Surface(788x50x32, global_alpha=255)&gt; is not None and 788 == 806)
FAILED tests/test_ui_manager.py::TestUIManager::test_draw_ui - AssertionError: Colours not equal at: 62, 10
========== 14 failed, 1167 passed, 84 deselected in 216.63s (0:03:36) ==========</pre>

python314Packages.pygame-gui
<pre>E
E                 Use -v to get more diff

tests/test_ui_manager.py:236: AssertionError
=========================== short test summary info ============================
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_on_hovered - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_on_unhovered - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_set_active - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_set_inactive - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_text_box_layout.py::TestTextBoxLayout::test_set_cursor_position - AssertionError: assert 17 == 18
FAILED tests/test_core/test_text/test_text_box_layout.py::TestTextBoxLayout::test_set_cursor_from_click_pos - AssertionError: assert 17 == 18
FAILED tests/test_core/test_text/test_text_box_layout_row.py::TestTextBoxLayoutRow::test_set_default_text_colour - assert Color(0, 239, 0, 255) == Color(0, 255, 0, 255)
FAILED tests/test_core/test_text/test_text_box_layout_row.py::TestTextBoxLayoutRow::test_clear - assert Color(239, 239, 239, 239) == Color(255, 255, 255, 255)
FAILED tests/test_core/test_text/test_text_line_chunk.py::TestTextLineChunkFTFont::test_split - AssertionError: assert 63 == 62
FAILED tests/test_core/test_text/test_text_line_chunk.py::TestTextLineChunkFTFont::test_split_index - AssertionError: assert 63 == 62
FAILED tests/test_elements/test_ui_label.py::TestUILabel::test_set_text - assert (&lt;Surface(57x30x32, global_alpha=255)&gt; is not None and 57 == 56)
FAILED tests/test_elements/test_ui_text_box.py::TestUITextBox::test_creation_grow_to_fit_width - assert (&lt;Surface(789x50x32, global_alpha=255)&gt; is not None and 789 == 808)
FAILED tests/test_elements/test_ui_text_entry_box.py::TestUITextEntryBox::test_creation_grow_to_fit_width - assert (&lt;Surface(788x50x32, global_alpha=255)&gt; is not None and 788 == 806)
FAILED tests/test_ui_manager.py::TestUIManager::test_draw_ui - AssertionError: Colours not equal at: 62, 10
========== 14 failed, 1167 passed, 84 deselected in 135.00s (0:02:15) ==========</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- python313Packages.pygame-gui
- python313Packages.pygame-gui.dist
- python314Packages.pygame-gui
- python314Packages.pygame-gui.dist
- python314Packages.pytmx
- python314Packages.pytmx.dist

  :white_check_mark: 20 packages built:

- endgame-singularity
- endgame-singularity.dist
- nodezator
- nodezator.dist
- python313Packages.pygame-ce
- python313Packages.pygame-ce.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.gym
- python314Packages.gym.dist
- python314Packages.pettingzoo
- python314Packages.pettingzoo.dist
- python314Packages.pygame (python314Packages.pygame-ce)
- python314Packages.pygame.dist (python314Packages.pygame-ce.dist)
- python314Packages.pygetwindow
- python314Packages.pygetwindow.dist
- python314Packages.pyrect
- python314Packages.pyrect.dist
- python314Packages.tianshou
- python314Packages.tianshou.dist

---

Error logs: `aarch64-darwin`

python313Packages.pygame-gui
<pre>E
E                 Use -v to get more diff

tests/test_ui_manager.py:236: AssertionError
=========================== short test summary info ============================
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_on_hovered - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_on_unhovered - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_set_active - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_set_inactive - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_text_box_layout.py::TestTextBoxLayout::test_set_cursor_position - AssertionError: assert 17 == 18
FAILED tests/test_core/test_text/test_text_box_layout.py::TestTextBoxLayout::test_set_cursor_from_click_pos - AssertionError: assert 17 == 18
FAILED tests/test_core/test_text/test_text_box_layout_row.py::TestTextBoxLayoutRow::test_set_default_text_colour - assert Color(0, 239, 0, 255) == Color(0, 255, 0, 255)
FAILED tests/test_core/test_text/test_text_box_layout_row.py::TestTextBoxLayoutRow::test_clear - assert Color(239, 239, 239, 239) == Color(255, 255, 255, 255)
FAILED tests/test_core/test_text/test_text_line_chunk.py::TestTextLineChunkFTFont::test_split - AssertionError: assert 63 == 62
FAILED tests/test_core/test_text/test_text_line_chunk.py::TestTextLineChunkFTFont::test_split_index - AssertionError: assert 63 == 62
FAILED tests/test_elements/test_ui_label.py::TestUILabel::test_set_text - assert (&lt;Surface(57x30x32, global_alpha=255)&gt; is not None and 57 == 56)
FAILED tests/test_elements/test_ui_text_box.py::TestUITextBox::test_creation_grow_to_fit_width - assert (&lt;Surface(789x50x32, global_alpha=255)&gt; is not None and 789 == 808)
FAILED tests/test_elements/test_ui_text_entry_box.py::TestUITextEntryBox::test_creation_grow_to_fit_width - assert (&lt;Surface(788x50x32, global_alpha=255)&gt; is not None and 788 == 806)
FAILED tests/test_ui_manager.py::TestUIManager::test_draw_ui - AssertionError: Colours not equal at: 62, 10
=============== 14 failed, 1167 passed, 84 deselected in 32.00s ================</pre>

python314Packages.pygame-gui
<pre>E
E                 Use -v to get more diff

tests/test_ui_manager.py:236: AssertionError
=========================== short test summary info ============================
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_on_hovered - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_on_unhovered - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_set_active - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_hyperlink_text_chunk.py::TestHyperlinkTextChunk::test_set_inactive - assert Color(230, 26, 26, 255) == Color(255, 0, 0, 255)
FAILED tests/test_core/test_text/test_text_box_layout.py::TestTextBoxLayout::test_set_cursor_position - AssertionError: assert 17 == 18
FAILED tests/test_core/test_text/test_text_box_layout.py::TestTextBoxLayout::test_set_cursor_from_click_pos - AssertionError: assert 17 == 18
FAILED tests/test_core/test_text/test_text_box_layout_row.py::TestTextBoxLayoutRow::test_set_default_text_colour - assert Color(0, 239, 0, 255) == Color(0, 255, 0, 255)
FAILED tests/test_core/test_text/test_text_box_layout_row.py::TestTextBoxLayoutRow::test_clear - assert Color(239, 239, 239, 239) == Color(255, 255, 255, 255)
FAILED tests/test_core/test_text/test_text_line_chunk.py::TestTextLineChunkFTFont::test_split - AssertionError: assert 63 == 62
FAILED tests/test_core/test_text/test_text_line_chunk.py::TestTextLineChunkFTFont::test_split_index - AssertionError: assert 63 == 62
FAILED tests/test_elements/test_ui_label.py::TestUILabel::test_set_text - assert (&lt;Surface(57x30x32, global_alpha=255)&gt; is not None and 57 == 56)
FAILED tests/test_elements/test_ui_text_box.py::TestUITextBox::test_creation_grow_to_fit_width - assert (&lt;Surface(789x50x32, global_alpha=255)&gt; is not None and 789 == 808)
FAILED tests/test_elements/test_ui_text_entry_box.py::TestUITextEntryBox::test_creation_grow_to_fit_width - assert (&lt;Surface(788x50x32, global_alpha=255)&gt; is not None and 788 == 806)
FAILED tests/test_ui_manager.py::TestUIManager::test_draw_ui - AssertionError: Colours not equal at: 62, 10
========== 14 failed, 1167 passed, 84 deselected in 82.23s (0:01:22) ===========</pre>
