From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_qtile-extras_0.33.0_=E2=86=92_0.34.1?=
Date: Tue, 16 Dec 2025 18:50:25 +0000
Message-ID: <471423.c3661930218@nixpkgs.nixlore.dev>
In-Reply-To: <471423@nixpkgs.nixlore.dev>
References: <471423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471423#issuecomment-3661930218
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something is wrong with the last release of `qtile-extras`, which i need to investigate:
```
...
       > FAILED test/widget/test_tooltip.py::test_tooltip_padding[1-x11-tooltip_manager0-expected0] - ValueError: too many values to unpack (expected 2)
       > FAILED test/widget/test_tooltip.py::test_tooltip_padding[1-x11-tooltip_manager1-expected1] - ValueError: too many values to unpack (expected 2)
       > FAILED test/widget/test_tooltip.py::test_tooltip_padding[1-x11-tooltip_manager2-expected2] - ValueError: too many values to unpack (expected 2)
       > FAILED test/widget/test_tooltip.py::test_tooltip_padding[1-x11-tooltip_manager3-expected3] - ValueError: too many values to unpack (expected 2)
       > FAILED test/widget/test_tooltip.py::test_tooltip_padding[1-x11-tooltip_manager4-expected4] - ValueError: too many values to unpack (expected 2)
       > FAILED test/widget/test_tooltip.py::test_tooltip_cancel_timer[1-x11-tooltip_manager0] - ValueError: too many values to unpack (expected 2)
       > FAILED test/widget/test_tvhwidget.py::test_tvh_widget_popup[1-x11-tvh_manager0] - ValueError: too many values to unpack (expected 2)
       > FAILED test/widget/test_wordclock.py::test_wordclock_language[1-x11-dutch] - ValueError: too many values to unpack (expected 2)
       > FAILED test/widget/test_wordclock.py::test_wordclock_language[1-x11-english] - ValueError: too many values to unpack (expected 2)
       > FAILED test/widget/test_wordclock.py::test_wordclock_language[1-x11-finnish] - ValueError: too many values to unpack (expected 2)
       > FAILED test/widget/test_wordclock.py::test_wordclock_language[1-x11-french] - ValueError: too many values to unpack (expected 2)
       > FAILED test/widget/test_wordclock.py::test_wordclock_language[1-x11-portuguese] - ValueError: too many values to unpack (expected 2)
       > FAILED test/widget/test_wordclock.py::test_wordclock_language[1-x11-spanish] - ValueError: too many values to unpack (expected 2)
       > FAILED test/widget/test_wordclock.py::test_wordclock_language[1-x11-swedish] - ValueError: too many values to unpack (expected 2)
= 90 failed, 260 passed, 1 skipped, 80 deselected, 1 xfailed, 123 warnings, 11 rerun in 97.12s (0:01:37) =
```
