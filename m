From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mistral-vibe: 2.23.3 -> 2.24.0
Date: Fri, 07 Aug 2026 21:37:11 +0000
Message-ID: <549949.c5222248007@nixpkgs.nixlore.dev>
In-Reply-To: <549949@nixpkgs.nixlore.dev>
References: <549949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549949#issuecomment-5222248007
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
=========================== short test summary info ============================
FAILED tests/autocompletion/test_file_indexer.py::test_updates_index_on_file_creation - assert False
 +  where False = _wait_for(<function test_updates_index_on_file_creation.<locals>.<lambda> at 0x1088262a0>)
FAILED tests/autocompletion/test_file_indexer.py::test_updates_index_on_file_rename - assert False
 +  where False = _wait_for(<function test_updates_index_on_file_rename.<locals>.<lambda> at 0x1184262a0>)
FAILED tests/autocompletion/test_file_indexer.py::test_updates_index_on_file_deletion - assert False
 +  where False = _wait_for(<function test_updates_index_on_file_deletion.<locals>.<lambda> at 0x113874670>)
FAILED tests/autocompletion/test_file_indexer.py::test_updates_index_on_folder_rename - assert False
 +  where False = _wait_for(<function test_updates_index_on_folder_rename.<locals>.<lambda> at 0x11870c5c0>)
FAILED tests/autocompletion/test_file_indexer.py::test_updates_index_incrementally_by_default - assert False
 +  where False = _wait_for(<function test_updates_index_incrementally_by_default.<locals>.<lambda> at 0x113874ca0>)
FAILED tests/autocompletion/test_file_indexer.py::test_rebuilds_index_when_mass_change_threshold_is_exceeded - assert False
 +  where False = _wait_for(<function test_rebuilds_index_when_mass_change_threshold_is_exceeded.<locals>.<lambda> at 0x11870cd50>)
FAILED tests/autocompletion/test_file_indexer.py::test_watcher_toggle_flow_off_on_off - assert False
 +  where False = _wait_for(<function _assert_created_file_is_indexed.<locals>.<lambda> at 0x113875640>)
FAILED tests/onboarding/test_ui_onboarding.py::test_ui_delays_browser_sign_in_url_help - AssertionError: assert 'If your browser did not open, copy this URL (press c).' == ''

  + If your browser did not open, copy this URL (press c).
===== 8 failed, 8487 passed, 15 skipped, 39 warnings in 360.15s (0:06:00) ======
```
You were probably slightly too aggressive with test disabling ^^
