From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimsort: 1.14.1 -> 1.17.1, add twstagg as maintainer, drop patches for upstream env hooks
Date: Sun, 18 Oct 2026 14:18:34 +0000
Message-ID: <574912.c6250982128@nixpkgs.nixlore.dev>
In-Reply-To: <574912@nixpkgs.nixlore.dev>
References: <574912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574912#issuecomment-6250982128
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574912`
Commit: `c9c6741bc0cda6c5ca8800df1ed1562c74dde740`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- rimsort

---

rimsort
<pre>                    &quot;index&quot;: 2,
                }
            ],
        )
        save_mock = MagicMock()
        mock_settings_controller.settings.save = save_mock
        mc = MainContent(
            mock_settings_controller.settings,
            metadata_controller=mock_metadata_controller,
        )
        mc._test_save_mock = save_mock  # type: ignore[attr-defined]
&gt;       monkeypatch.setattr(mc, &quot;__duplicate_mods_prompt&quot;, Mock())
E       AttributeError: &lt;app.views.main_content_panel.MainContent(0x55555abda5e0) at 0x7fffc1d1b580&gt; has no attribute &#x27;__duplicate_mods_prompt&#x27;

tests/views/test_main_content_divider_import.py:40: AttributeError
=========================== short test summary info ============================
ERROR tests/views/test_main_content_divider_import.py::test_importing_xml_mod_list_clears_stale_dividers - AttributeError: &lt;app.views.main_content_panel.MainContent(0x55555abda5e0) a...
ERROR tests/views/test_main_content_divider_import.py::test_appending_xml_mod_list_appends_only_new_mods - AttributeError: &lt;app.views.main_content_panel.MainContent(0x55555abda5e0) a...
================== 1561 passed, 3 skipped, 2 errors in 15.86s ==================
/nix/store/j5wkxxf93gxc00mc9zl832sb6w0digjz-pytest-check-hook/nix-support/setup-hook: line 23:  1025 Segmentation fault         (core dumped) /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>
