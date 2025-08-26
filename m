From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pythonPackages313.textstat
Date: Tue, 26 Aug 2025 09:36:45 +0000
Message-ID: <437063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437063
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/305675428

### Steps to reproduce

Attempt to use devtoolbox which relies on this python dep

### Relevant log output

```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/sgzldmwid3i7rjpiacp5s0kgyi1s528p-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/textstat/textstat.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py:599: SetuptoolsDeprecationWarning: Invalid dash-separated key 'description-file' in 'metadata' (setup.cfg), please use the underscore name 'description_file' instead.
!!

        ********************************************************************************
        Usage of dash-separated 'description-file' will not be supported in future
        versions. Please use the underscore name 'description_file' instead.

        By 2026-Mar-03, you need to update your project and remove deprecated calls
        or your builds will no longer be supported.

        See https://setuptools.pypa.io/en/latest/userguide/declarative_config.html for details.
        ********************************************************************************

!!
  opt = self._enforce_underscore(opt, section)
Warning: 'classifiers' should be a list, got type 'tuple'
/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py:599: SetuptoolsDeprecationWarning: Invalid dash-separated key 'description-file' in 'metadata' (setup.cfg), please use the underscore name 'description_file' instead.
!!

        ********************************************************************************
        Usage of dash-separated 'description-file' will not be supported in future
        versions. Please use the underscore name 'description_file' instead.
        (Affected: textstat).

        By 2026-Mar-03, you need to update your project and remove deprecated calls
        or your builds will no longer be supported.

        See https://setuptools.pypa.io/en/latest/userguide/declarative_config.html for details.
        ********************************************************************************

!!
  opt = self._enforce_underscore(opt, section)
running egg_info
creating textstat.egg-info
writing textstat.egg-info/PKG-INFO
writing dependency_links to textstat.egg-info/dependency_links.txt
writing requirements to textstat.egg-info/requires.txt
writing top-level names to textstat.egg-info/top_level.txt
writing manifest file 'textstat.egg-info/SOURCES.txt'
reading manifest file 'textstat.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no previously-included files matching '**/*.pyc' found anywhere in distribution
adding license file 'LICENSE'
writing manifest file 'textstat.egg-info/SOURCES.txt'
[1m* Building wheel...[0m
Warning: 'classifiers' should be a list, got type 'tuple'
/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py:599: SetuptoolsDeprecationWarning: Invalid dash-separated key 'description-file' in 'metadata' (setup.cfg), please use the underscore name 'description_file' instead.
!!

        ********************************************************************************
        Usage of dash-separated 'description-file' will not be supported in future
        versions. Please use the underscore name 'description_file' instead.
        (Affected: textstat).

        By 2026-Mar-03, you need to update your project and remove deprecated calls
        or your builds will no longer be supported.

        See https://setuptools.pypa.io/en/latest/userguide/declarative_config.html for details.
        ********************************************************************************

!!
  opt = self._enforce_underscore(opt, section)
running bdist_wheel
running build
running build_py
creating build/lib/tests
copying tests/__init__.py -> build/lib/tests
creating build/lib/textstat
copying textstat/__init__.py -> build/lib/textstat
copying textstat/textstat.py -> build/lib/textstat
creating build/lib/tests/backend
copying tests/backend/__init__.py -> build/lib/tests/backend
copying tests/backend/resources.py -> build/lib/tests/backend
creating build/lib/tests/textstat
copying tests/textstat/__init__.py -> build/lib/tests/textstat
copying tests/textstat/test_legacy_round.py -> build/lib/tests/textstat
copying tests/textstat/test_set_lang.py -> build/lib/tests/textstat
copying tests/textstat/test_set_rm_apostrophe.py -> build/lib/tests/textstat
copying tests/textstat/test_text_standard.py -> build/lib/tests/textstat
creating build/lib/tests/backend/counts
copying tests/backend/counts/__init__.py -> build/lib/tests/backend/counts
copying tests/backend/counts/test_count_arabic_long_words.py -> build/lib/tests/backend/counts
copying tests/backend/counts/test_count_arabic_syllables.py -> build/lib/tests/backend/counts
copying tests/backend/counts/test_count_chars.py -> build/lib/tests/backend/counts
copying tests/backend/counts/test_count_complex_arabic_words.py -> build/lib/tests/backend/counts
copying tests/backend/counts/test_count_difficult_words.py -> build/lib/tests/backend/counts
copying tests/backend/counts/test_count_faseeh.py -> build/lib/tests/backend/counts
copying tests/backend/counts/test_count_letters.py -> build/lib/tests/backend/counts
copying tests/backend/counts/test_count_long_words.py -> build/lib/tests/backend/counts
copying tests/backend/counts/test_count_miniwords.py -> build/lib/tests/backend/counts
copying tests/backend/counts/test_count_monosyllable_words.py -> build/lib/tests/backend/counts
copying tests/backend/counts/test_count_polysyllable_words.py -> build/lib/tests/backend/counts
copying tests/backend/counts/test_count_sentences.py -> build/lib/tests/backend/counts
copying tests/backend/counts/test_count_syllables.py -> build/lib/tests/backend/counts
copying tests/backend/counts/test_count_words.py -> build/lib/tests/backend/counts
creating build/lib/tests/backend/metrics
copying tests/backend/metrics/__init__.py -> build/lib/tests/backend/metrics
copying tests/backend/metrics/test_automated_readability_index.py -> build/lib/tests/backend/metrics
copying tests/backend/metrics/test_chars_per_word.py -> build/lib/tests/backend/metrics
copying tests/backend/metrics/test_coleman_liau_index.py -> build/lib/tests/backend/metrics
copying tests/backend/metrics/test_crawford.py -> build/lib/tests/backend/metrics
copying tests/backend/metrics/test_dale_chall_readability_score.py -> build/lib/tests/backend/metrics
copying tests/backend/metrics/test_dale_chall_readability_score_v2.py -> build/lib/tests/backend/metrics
copying tests/backend/metrics/test_fernandez_huerta.py -> build/lib/tests/backend/metrics
copying tests/backend/metrics/test_flesch_kincaid_grade.py -> build/lib/tests/backend/metrics
copying tests/backend/metrics/test_flesch_reading_ease.py -> build/lib/tests/backend/metrics
copying tests/backend/metrics/test_gulpease_index.py -> build/lib/tests/backend/metrics
copying tests/backend/metrics/test_gunning_fog.py -> build/lib/tests/backend/metrics
copying tests/backend/metrics/test_gutierrez_polini.py -> build/lib/tests/backend/metrics
copying tests/backend/metrics/test_letters_per_word.py -> build/lib/tests/backend/metrics
copying tests/backend/metrics/test_linsear_write_formula.py -> build/lib/tests/backend/metrics
copying tests/backend/metrics/test_lix.py -> build/lib/tests/backend/metrics
copying tests/backend/metrics/test_osman.py -> build/lib/tests/backend/metrics
copying tests/backend/metrics/test_reading_time.py -> build/lib/tests/backend/metrics
copying tests/backend/metrics/test_rix.py -> build/lib/tests/backend/metrics
copying tests/backend/metrics/test_sentences_per_word.py -> build/lib/tests/backend/metrics
copying tests/backend/metrics/test_smog_index.py -> build/lib/tests/backend/metrics
copying tests/backend/metrics/test_spache_readability.py -> build/lib/tests/backend/metrics
copying tests/backend/metrics/test_syllables_per_word.py -> build/lib/tests/backend/metrics
copying tests/backend/metrics/test_szigriszt_pazos.py -> build/lib/tests/backend/metrics
copying tests/backend/metrics/test_text_standard.py -> build/lib/tests/backend/metrics
copying tests/backend/metrics/test_wiener_sachtextformel.py -> build/lib/tests/backend/metrics
copying tests/backend/metrics/test_words_per_sentence.py -> build/lib/tests/backend/metrics
creating build/lib/tests/backend/selections
copying tests/backend/selections/__init__.py -> build/lib/tests/backend/selections
copying tests/backend/selections/test_list_difficult_words.py -> build/lib/tests/backend/selections
copying tests/backend/selections/test_list_words.py -> build/lib/tests/backend/selections
copying tests/backend/selections/test_set_difficult_words.py -> build/lib/tests/backend/selections
creating build/lib/tests/backend/transformations
copying tests/backend/transformations/__init__.py -> build/lib/tests/backend/transformations
copying tests/backend/transformations/test_remove_punctuation.py -> build/lib/tests/backend/transformations
creating build/lib/tests/backend/utils
copying tests/backend/utils/__init__.py -> build/lib/tests/backend/utils
copying tests/backend/utils/test_get_cmudict.py -> build/lib/tests/backend/utils
copying tests/backend/utils/test_get_grade_suffix.py -> build/lib/tests/backend/utils
copying tests/backend/utils/test_get_lang_cfg.py -> build/lib/tests/backend/utils
copying tests/backend/utils/test_get_lang_easy_words.py -> build/lib/tests/backend/utils
copying tests/backend/utils/test_get_lang_root.py -> build/lib/tests/backend/utils
copying tests/backend/utils/test_get_pyphen.py -> build/lib/tests/backend/utils
copying tests/backend/utils/test_get_typed_cache.py -> build/lib/tests/backend/utils
creating build/lib/tests/backend/validations
copying tests/backend/validations/__init__.py -> build/lib/tests/backend/validations
copying tests/backend/validations/test_is_difficult_word.py -> build/lib/tests/backend/validations
creating build/lib/textstat/backend
copying textstat/backend/__init__.py -> build/lib/textstat/backend
creating build/lib/textstat/backend/counts
copying textstat/backend/counts/__init__.py -> build/lib/textstat/backend/counts
copying textstat/backend/counts/_count_arabic_long_words.py -> build/lib/textstat/backend/counts
copying textstat/backend/counts/_count_arabic_syllables.py -> build/lib/textstat/backend/counts
copying textstat/backend/counts/_count_chars.py -> build/lib/textstat/backend/counts
copying textstat/backend/counts/_count_complex_arabic_words.py -> build/lib/textstat/backend/counts
copying textstat/backend/counts/_count_difficult_words.py -> build/lib/textstat/backend/counts
copying textstat/backend/counts/_count_faseeh.py -> build/lib/textstat/backend/counts
copying textstat/backend/counts/_count_letters.py -> build/lib/textstat/backend/counts
copying textstat/backend/counts/_count_long_words.py -> build/lib/textstat/backend/counts
copying textstat/backend/counts/_count_miniwords.py -> build/lib/textstat/backend/counts
copying textstat/backend/counts/_count_monosyllable_words.py -> build/lib/textstat/backend/counts
copying textstat/backend/counts/_count_polysyllable_words.py -> build/lib/textstat/backend/counts
copying textstat/backend/counts/_count_sentences.py -> build/lib/textstat/backend/counts
copying textstat/backend/counts/_count_syllables.py -> build/lib/textstat/backend/counts
copying textstat/backend/counts/_count_words.py -> build/lib/textstat/backend/counts
creating build/lib/textstat/backend/metrics
copying textstat/backend/metrics/__init__.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_automated_readability_index.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_chars_per_word.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_coleman_liau_index.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_crawford.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_dale_chall_readability_score.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_dale_chall_readability_score_v2.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_fernandez_huerta.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_flesch_kincaid_grade.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_flesch_reading_ease.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_gulpease_index.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_gunning_fog.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_gutierrez_polini.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_letters_per_word.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_linsear_write_formula.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_lix.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_mcalpine_eflaw.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_osman.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_reading_time.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_rix.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_sentences_per_word.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_smog_index.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_spache_readability.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_syllables_per_word.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_szigriszt_pazos.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_text_standard.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_wiener_sachtextformel.py -> build/lib/textstat/backend/metrics
copying textstat/backend/metrics/_words_per_sentence.py -> build/lib/textstat/backend/metrics
creating build/lib/textstat/backend/selections
copying textstat/backend/selections/__init__.py -> build/lib/textstat/backend/selections
copying textstat/backend/selections/_list_difficult_words.py -> build/lib/textstat/backend/selections
copying textstat/backend/selections/_list_words.py -> build/lib/textstat/backend/selections
copying textstat/backend/selections/_set_difficult_words.py -> build/lib/textstat/backend/selections
creating build/lib/textstat/backend/transformations
copying textstat/backend/transformations/__init__.py -> build/lib/textstat/backend/transformations
copying textstat/backend/transformations/_remove_punctuation.py -> build/lib/textstat/backend/transformations
creating build/lib/textstat/backend/utils
copying textstat/backend/utils/__init__.py -> build/lib/textstat/backend/utils
copying textstat/backend/utils/_get_cmudict.py -> build/lib/textstat/backend/utils
copying textstat/backend/utils/_get_grade_suffix.py -> build/lib/textstat/backend/utils
copying textstat/backend/utils/_get_lang_cfg.py -> build/lib/textstat/backend/utils
copying textstat/backend/utils/_get_lang_easy_words.py -> build/lib/textstat/backend/utils
copying textstat/backend/utils/_get_lang_root.py -> build/lib/textstat/backend/utils
copying textstat/backend/utils/_get_pyphen.py -> build/lib/textstat/backend/utils
copying textstat/backend/utils/_typed_cache.py -> build/lib/textstat/backend/utils
copying textstat/backend/utils/constants.py -> build/lib/textstat/backend/utils
creating build/lib/textstat/backend/validations
copying textstat/backend/validations/__init__.py -> build/lib/textstat/backend/validations
copying textstat/backend/validations/_is_difficult_word.py -> build/lib/textstat/backend/validations
running egg_info
writing textstat.egg-info/PKG-INFO
writing dependency_links to textstat.egg-info/dependency_links.txt
writing requirements to textstat.egg-info/requires.txt
writing top-level names to textstat.egg-info/top_level.txt
reading manifest file 'textstat.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no previously-included files matching '**/*.pyc' found anywhere in distribution
adding license file 'LICENSE'
writing manifest file 'textstat.egg-info/SOURCES.txt'
/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/command/build_py.py:212: _Warning: Package 'textstat.resources.en' is absent from the `packages` configuration.
!!

        ********************************************************************************
        ############################
        # Package would be ignored #
        ############################
        Python recognizes 'textstat.resources.en' as an importable package[^1],
        but it is absent from setuptools' `packages` configuration.

        This leads to an ambiguous overall configuration. If you want to distribute this
        package, please make sure that 'textstat.resources.en' is explicitly added
        to the `packages` configuration field.

        Alternatively, you can also rely on setuptools' discovery methods
        (for example by using `find_namespace_packages(...)`/`find_namespace:`
        instead of `find_packages(...)`/`find:`).

        You can read more about "package discovery" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/package_discovery.html

        If you don't want 'textstat.resources.en' to be distributed and are
        already explicitly excluding 'textstat.resources.en' via
        `find_namespace_packages(...)/find_namespace` or `find_packages(...)/find`,
        you can try to use `exclude_package_data`, or `include-package-data=False` in
        combination with a more fine grained `package-data` configuration.

        You can read more about "package data files" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/datafiles.html


        [^1]: For Python, any directory (with suitable naming) can be imported,
              even if it does not contain any `.py` files.
              On the other hand, currently there is no concept of package data
              directory, all directories are treated like packages.
        ********************************************************************************

!!
  check.warn(importable)
/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/command/build_py.py:212: _Warning: Package 'textstat.resources.es' is absent from the `packages` configuration.
!!

        ********************************************************************************
        ############################
        # Package would be ignored #
        ############################
        Python recognizes 'textstat.resources.es' as an importable package[^1],
        but it is absent from setuptools' `packages` configuration.

        This leads to an ambiguous overall configuration. If you want to distribute this
        package, please make sure that 'textstat.resources.es' is explicitly added
        to the `packages` configuration field.

        Alternatively, you can also rely on setuptools' discovery methods
        (for example by using `find_namespace_packages(...)`/`find_namespace:`
        instead of `find_packages(...)`/`find:`).

        You can read more about "package discovery" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/package_discovery.html

        If you don't want 'textstat.resources.es' to be distributed and are
        already explicitly excluding 'textstat.resources.es' via
        `find_namespace_packages(...)/find_namespace` or `find_packages(...)/find`,
        you can try to use `exclude_package_data`, or `include-package-data=False` in
        combination with a more fine grained `package-data` configuration.

        You can read more about "package data files" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/datafiles.html


        [^1]: For Python, any directory (with suitable naming) can be imported,
              even if it does not contain any `.py` files.
              On the other hand, currently there is no concept of package data
              directory, all directories are treated like packages.
        ********************************************************************************

!!
  check.warn(importable)
creating build/lib/textstat/resources/en
copying textstat/resources/en/easy_words.txt -> build/lib/textstat/resources/en
creating build/lib/textstat/resources/es
copying textstat/resources/es/easy_words.txt -> build/lib/textstat/resources/es
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/tests
copying build/lib/tests/__init__.py -> build/bdist.linux-x86_64/wheel/./tests
creating build/bdist.linux-x86_64/wheel/tests/backend
copying build/lib/tests/backend/__init__.py -> build/bdist.linux-x86_64/wheel/./tests/backend
copying build/lib/tests/backend/resources.py -> build/bdist.linux-x86_64/wheel/./tests/backend
creating build/bdist.linux-x86_64/wheel/tests/backend/counts
copying build/lib/tests/backend/counts/__init__.py -> build/bdist.linux-x86_64/wheel/./tests/backend/counts
copying build/lib/tests/backend/counts/test_count_arabic_long_words.py -> build/bdist.linux-x86_64/wheel/./tests/backend/counts
copying build/lib/tests/backend/counts/test_count_arabic_syllables.py -> build/bdist.linux-x86_64/wheel/./tests/backend/counts
copying build/lib/tests/backend/counts/test_count_chars.py -> build/bdist.linux-x86_64/wheel/./tests/backend/counts
copying build/lib/tests/backend/counts/test_count_complex_arabic_words.py -> build/bdist.linux-x86_64/wheel/./tests/backend/counts
copying build/lib/tests/backend/counts/test_count_difficult_words.py -> build/bdist.linux-x86_64/wheel/./tests/backend/counts
copying build/lib/tests/backend/counts/test_count_faseeh.py -> build/bdist.linux-x86_64/wheel/./tests/backend/counts
copying build/lib/tests/backend/counts/test_count_letters.py -> build/bdist.linux-x86_64/wheel/./tests/backend/counts
copying build/lib/tests/backend/counts/test_count_long_words.py -> build/bdist.linux-x86_64/wheel/./tests/backend/counts
copying build/lib/tests/backend/counts/test_count_miniwords.py -> build/bdist.linux-x86_64/wheel/./tests/backend/counts
copying build/lib/tests/backend/counts/test_count_monosyllable_words.py -> build/bdist.linux-x86_64/wheel/./tests/backend/counts
copying build/lib/tests/backend/counts/test_count_polysyllable_words.py -> build/bdist.linux-x86_64/wheel/./tests/backend/counts
copying build/lib/tests/backend/counts/test_count_sentences.py -> build/bdist.linux-x86_64/wheel/./tests/backend/counts
copying build/lib/tests/backend/counts/test_count_syllables.py -> build/bdist.linux-x86_64/wheel/./tests/backend/counts
copying build/lib/tests/backend/counts/test_count_words.py -> build/bdist.linux-x86_64/wheel/./tests/backend/counts
creating build/bdist.linux-x86_64/wheel/tests/backend/metrics
copying build/lib/tests/backend/metrics/__init__.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
copying build/lib/tests/backend/metrics/test_automated_readability_index.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
copying build/lib/tests/backend/metrics/test_chars_per_word.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
copying build/lib/tests/backend/metrics/test_coleman_liau_index.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
copying build/lib/tests/backend/metrics/test_crawford.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
copying build/lib/tests/backend/metrics/test_dale_chall_readability_score.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
copying build/lib/tests/backend/metrics/test_dale_chall_readability_score_v2.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
copying build/lib/tests/backend/metrics/test_fernandez_huerta.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
copying build/lib/tests/backend/metrics/test_flesch_kincaid_grade.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
copying build/lib/tests/backend/metrics/test_flesch_reading_ease.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
copying build/lib/tests/backend/metrics/test_gulpease_index.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
copying build/lib/tests/backend/metrics/test_gunning_fog.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
copying build/lib/tests/backend/metrics/test_gutierrez_polini.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
copying build/lib/tests/backend/metrics/test_letters_per_word.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
copying build/lib/tests/backend/metrics/test_linsear_write_formula.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
copying build/lib/tests/backend/metrics/test_lix.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
copying build/lib/tests/backend/metrics/test_osman.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
copying build/lib/tests/backend/metrics/test_reading_time.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
copying build/lib/tests/backend/metrics/test_rix.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
copying build/lib/tests/backend/metrics/test_sentences_per_word.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
copying build/lib/tests/backend/metrics/test_smog_index.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
copying build/lib/tests/backend/metrics/test_spache_readability.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
copying build/lib/tests/backend/metrics/test_syllables_per_word.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
copying build/lib/tests/backend/metrics/test_szigriszt_pazos.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
copying build/lib/tests/backend/metrics/test_text_standard.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
copying build/lib/tests/backend/metrics/test_wiener_sachtextformel.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
copying build/lib/tests/backend/metrics/test_words_per_sentence.py -> build/bdist.linux-x86_64/wheel/./tests/backend/metrics
creating build/bdist.linux-x86_64/wheel/tests/backend/selections
copying build/lib/tests/backend/selections/__init__.py -> build/bdist.linux-x86_64/wheel/./tests/backend/selections
copying build/lib/tests/backend/selections/test_list_difficult_words.py -> build/bdist.linux-x86_64/wheel/./tests/backend/selections
copying build/lib/tests/backend/selections/test_list_words.py -> build/bdist.linux-x86_64/wheel/./tests/backend/selections
copying build/lib/tests/backend/selections/test_set_difficult_words.py -> build/bdist.linux-x86_64/wheel/./tests/backend/selections
creating build/bdist.linux-x86_64/wheel/tests/backend/transformations
copying build/lib/tests/backend/transformations/__init__.py -> build/bdist.linux-x86_64/wheel/./tests/backend/transformations
copying build/lib/tests/backend/transformations/test_remove_punctuation.py -> build/bdist.linux-x86_64/wheel/./tests/backend/transformations
creating build/bdist.linux-x86_64/wheel/tests/backend/utils
copying build/lib/tests/backend/utils/__init__.py -> build/bdist.linux-x86_64/wheel/./tests/backend/utils
copying build/lib/tests/backend/utils/test_get_cmudict.py -> build/bdist.linux-x86_64/wheel/./tests/backend/utils
copying build/lib/tests/backend/utils/test_get_grade_suffix.py -> build/bdist.linux-x86_64/wheel/./tests/backend/utils
copying build/lib/tests/backend/utils/test_get_lang_cfg.py -> build/bdist.linux-x86_64/wheel/./tests/backend/utils
copying build/lib/tests/backend/utils/test_get_lang_easy_words.py -> build/bdist.linux-x86_64/wheel/./tests/backend/utils
copying build/lib/tests/backend/utils/test_get_lang_root.py -> build/bdist.linux-x86_64/wheel/./tests/backend/utils
copying build/lib/tests/backend/utils/test_get_pyphen.py -> build/bdist.linux-x86_64/wheel/./tests/backend/utils
copying build/lib/tests/backend/utils/test_get_typed_cache.py -> build/bdist.linux-x86_64/wheel/./tests/backend/utils
creating build/bdist.linux-x86_64/wheel/tests/backend/validations
copying build/lib/tests/backend/validations/__init__.py -> build/bdist.linux-x86_64/wheel/./tests/backend/validations
copying build/lib/tests/backend/validations/test_is_difficult_word.py -> build/bdist.linux-x86_64/wheel/./tests/backend/validations
creating build/bdist.linux-x86_64/wheel/tests/textstat
copying build/lib/tests/textstat/__init__.py -> build/bdist.linux-x86_64/wheel/./tests/textstat
copying build/lib/tests/textstat/test_legacy_round.py -> build/bdist.linux-x86_64/wheel/./tests/textstat
copying build/lib/tests/textstat/test_set_lang.py -> build/bdist.linux-x86_64/wheel/./tests/textstat
copying build/lib/tests/textstat/test_set_rm_apostrophe.py -> build/bdist.linux-x86_64/wheel/./tests/textstat
copying build/lib/tests/textstat/test_text_standard.py -> build/bdist.linux-x86_64/wheel/./tests/textstat
creating build/bdist.linux-x86_64/wheel/textstat
copying build/lib/textstat/__init__.py -> build/bdist.linux-x86_64/wheel/./textstat
copying build/lib/textstat/textstat.py -> build/bdist.linux-x86_64/wheel/./textstat
creating build/bdist.linux-x86_64/wheel/textstat/backend
copying build/lib/textstat/backend/__init__.py -> build/bdist.linux-x86_64/wheel/./textstat/backend
creating build/bdist.linux-x86_64/wheel/textstat/backend/counts
copying build/lib/textstat/backend/counts/__init__.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/counts
copying build/lib/textstat/backend/counts/_count_arabic_long_words.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/counts
copying build/lib/textstat/backend/counts/_count_arabic_syllables.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/counts
copying build/lib/textstat/backend/counts/_count_chars.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/counts
copying build/lib/textstat/backend/counts/_count_complex_arabic_words.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/counts
copying build/lib/textstat/backend/counts/_count_difficult_words.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/counts
copying build/lib/textstat/backend/counts/_count_faseeh.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/counts
copying build/lib/textstat/backend/counts/_count_letters.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/counts
copying build/lib/textstat/backend/counts/_count_long_words.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/counts
copying build/lib/textstat/backend/counts/_count_miniwords.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/counts
copying build/lib/textstat/backend/counts/_count_monosyllable_words.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/counts
copying build/lib/textstat/backend/counts/_count_polysyllable_words.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/counts
copying build/lib/textstat/backend/counts/_count_sentences.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/counts
copying build/lib/textstat/backend/counts/_count_syllables.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/counts
copying build/lib/textstat/backend/counts/_count_words.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/counts
creating build/bdist.linux-x86_64/wheel/textstat/backend/metrics
copying build/lib/textstat/backend/metrics/__init__.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_automated_readability_index.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_chars_per_word.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_coleman_liau_index.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_crawford.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_dale_chall_readability_score.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_dale_chall_readability_score_v2.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_fernandez_huerta.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_flesch_kincaid_grade.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_flesch_reading_ease.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_gulpease_index.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_gunning_fog.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_gutierrez_polini.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_letters_per_word.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_linsear_write_formula.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_lix.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_mcalpine_eflaw.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_osman.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_reading_time.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_rix.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_sentences_per_word.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_smog_index.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_spache_readability.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_syllables_per_word.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_szigriszt_pazos.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_text_standard.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_wiener_sachtextformel.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
copying build/lib/textstat/backend/metrics/_words_per_sentence.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/metrics
creating build/bdist.linux-x86_64/wheel/textstat/backend/selections
copying build/lib/textstat/backend/selections/__init__.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/selections
copying build/lib/textstat/backend/selections/_list_difficult_words.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/selections
copying build/lib/textstat/backend/selections/_list_words.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/selections
copying build/lib/textstat/backend/selections/_set_difficult_words.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/selections
creating build/bdist.linux-x86_64/wheel/textstat/backend/transformations
copying build/lib/textstat/backend/transformations/__init__.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/transformations
copying build/lib/textstat/backend/transformations/_remove_punctuation.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/transformations
creating build/bdist.linux-x86_64/wheel/textstat/backend/utils
copying build/lib/textstat/backend/utils/__init__.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/utils
copying build/lib/textstat/backend/utils/_get_cmudict.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/utils
copying build/lib/textstat/backend/utils/_get_grade_suffix.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/utils
copying build/lib/textstat/backend/utils/_get_lang_cfg.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/utils
copying build/lib/textstat/backend/utils/_get_lang_easy_words.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/utils
copying build/lib/textstat/backend/utils/_get_lang_root.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/utils
copying build/lib/textstat/backend/utils/_get_pyphen.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/utils
copying build/lib/textstat/backend/utils/_typed_cache.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/utils
copying build/lib/textstat/backend/utils/constants.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/utils
creating build/bdist.linux-x86_64/wheel/textstat/backend/validations
copying build/lib/textstat/backend/validations/__init__.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/validations
copying build/lib/textstat/backend/validations/_is_difficult_word.py -> build/bdist.linux-x86_64/wheel/./textstat/backend/validations
creating build/bdist.linux-x86_64/wheel/textstat/resources
creating build/bdist.linux-x86_64/wheel/textstat/resources/en
copying build/lib/textstat/resources/en/easy_words.txt -> build/bdist.linux-x86_64/wheel/./textstat/resources/en
creating build/bdist.linux-x86_64/wheel/textstat/resources/es
copying build/lib/textstat/resources/es/easy_words.txt -> build/bdist.linux-x86_64/wheel/./textstat/resources/es
running install_egg_info
Copying textstat.egg-info to build/bdist.linux-x86_64/wheel/./textstat-0.7.7-py3.13.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/textstat-0.7.7.dist-info/WHEEL
creating '/build/source/dist/.tmp-339i4w10/textstat-0.7.7-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'tests/__init__.py'
adding 'tests/backend/__init__.py'
adding 'tests/backend/resources.py'
adding 'tests/backend/counts/__init__.py'
adding 'tests/backend/counts/test_count_arabic_long_words.py'
adding 'tests/backend/counts/test_count_arabic_syllables.py'
adding 'tests/backend/counts/test_count_chars.py'
adding 'tests/backend/counts/test_count_complex_arabic_words.py'
adding 'tests/backend/counts/test_count_difficult_words.py'
adding 'tests/backend/counts/test_count_faseeh.py'
adding 'tests/backend/counts/test_count_letters.py'
adding 'tests/backend/counts/test_count_long_words.py'
adding 'tests/backend/counts/test_count_miniwords.py'
adding 'tests/backend/counts/test_count_monosyllable_words.py'
adding 'tests/backend/counts/test_count_polysyllable_words.py'
adding 'tests/backend/counts/test_count_sentences.py'
adding 'tests/backend/counts/test_count_syllables.py'
adding 'tests/backend/counts/test_count_words.py'
adding 'tests/backend/metrics/__init__.py'
adding 'tests/backend/metrics/test_automated_readability_index.py'
adding 'tests/backend/metrics/test_chars_per_word.py'
adding 'tests/backend/metrics/test_coleman_liau_index.py'
adding 'tests/backend/metrics/test_crawford.py'
adding 'tests/backend/metrics/test_dale_chall_readability_score.py'
adding 'tests/backend/metrics/test_dale_chall_readability_score_v2.py'
adding 'tests/backend/metrics/test_fernandez_huerta.py'
adding 'tests/backend/metrics/test_flesch_kincaid_grade.py'
adding 'tests/backend/metrics/test_flesch_reading_ease.py'
adding 'tests/backend/metrics/test_gulpease_index.py'
adding 'tests/backend/metrics/test_gunning_fog.py'
adding 'tests/backend/metrics/test_gutierrez_polini.py'
adding 'tests/backend/metrics/test_letters_per_word.py'
adding 'tests/backend/metrics/test_linsear_write_formula.py'
adding 'tests/backend/metrics/test_lix.py'
adding 'tests/backend/metrics/test_osman.py'
adding 'tests/backend/metrics/test_reading_time.py'
adding 'tests/backend/metrics/test_rix.py'
adding 'tests/backend/metrics/test_sentences_per_word.py'
adding 'tests/backend/metrics/test_smog_index.py'
adding 'tests/backend/metrics/test_spache_readability.py'
adding 'tests/backend/metrics/test_syllables_per_word.py'
adding 'tests/backend/metrics/test_szigriszt_pazos.py'
adding 'tests/backend/metrics/test_text_standard.py'
adding 'tests/backend/metrics/test_wiener_sachtextformel.py'
adding 'tests/backend/metrics/test_words_per_sentence.py'
adding 'tests/backend/selections/__init__.py'
adding 'tests/backend/selections/test_list_difficult_words.py'
adding 'tests/backend/selections/test_list_words.py'
adding 'tests/backend/selections/test_set_difficult_words.py'
adding 'tests/backend/transformations/__init__.py'
adding 'tests/backend/transformations/test_remove_punctuation.py'
adding 'tests/backend/utils/__init__.py'
adding 'tests/backend/utils/test_get_cmudict.py'
adding 'tests/backend/utils/test_get_grade_suffix.py'
adding 'tests/backend/utils/test_get_lang_cfg.py'
adding 'tests/backend/utils/test_get_lang_easy_words.py'
adding 'tests/backend/utils/test_get_lang_root.py'
adding 'tests/backend/utils/test_get_pyphen.py'
adding 'tests/backend/utils/test_get_typed_cache.py'
adding 'tests/backend/validations/__init__.py'
adding 'tests/backend/validations/test_is_difficult_word.py'
adding 'tests/textstat/__init__.py'
adding 'tests/textstat/test_legacy_round.py'
adding 'tests/textstat/test_set_lang.py'
adding 'tests/textstat/test_set_rm_apostrophe.py'
adding 'tests/textstat/test_text_standard.py'
adding 'textstat/__init__.py'
adding 'textstat/textstat.py'
adding 'textstat/backend/__init__.py'
adding 'textstat/backend/counts/__init__.py'
adding 'textstat/backend/counts/_count_arabic_long_words.py'
adding 'textstat/backend/counts/_count_arabic_syllables.py'
adding 'textstat/backend/counts/_count_chars.py'
adding 'textstat/backend/counts/_count_complex_arabic_words.py'
adding 'textstat/backend/counts/_count_difficult_words.py'
adding 'textstat/backend/counts/_count_faseeh.py'
adding 'textstat/backend/counts/_count_letters.py'
adding 'textstat/backend/counts/_count_long_words.py'
adding 'textstat/backend/counts/_count_miniwords.py'
adding 'textstat/backend/counts/_count_monosyllable_words.py'
adding 'textstat/backend/counts/_count_polysyllable_words.py'
adding 'textstat/backend/counts/_count_sentences.py'
adding 'textstat/backend/counts/_count_syllables.py'
adding 'textstat/backend/counts/_count_words.py'
adding 'textstat/backend/metrics/__init__.py'
adding 'textstat/backend/metrics/_automated_readability_index.py'
adding 'textstat/backend/metrics/_chars_per_word.py'
adding 'textstat/backend/metrics/_coleman_liau_index.py'
adding 'textstat/backend/metrics/_crawford.py'
adding 'textstat/backend/metrics/_dale_chall_readability_score.py'
adding 'textstat/backend/metrics/_dale_chall_readability_score_v2.py'
adding 'textstat/backend/metrics/_fernandez_huerta.py'
adding 'textstat/backend/metrics/_flesch_kincaid_grade.py'
adding 'textstat/backend/metrics/_flesch_reading_ease.py'
adding 'textstat/backend/metrics/_gulpease_index.py'
adding 'textstat/backend/metrics/_gunning_fog.py'
adding 'textstat/backend/metrics/_gutierrez_polini.py'
adding 'textstat/backend/metrics/_letters_per_word.py'
adding 'textstat/backend/metrics/_linsear_write_formula.py'
adding 'textstat/backend/metrics/_lix.py'
adding 'textstat/backend/metrics/_mcalpine_eflaw.py'
adding 'textstat/backend/metrics/_osman.py'
adding 'textstat/backend/metrics/_reading_time.py'
adding 'textstat/backend/metrics/_rix.py'
adding 'textstat/backend/metrics/_sentences_per_word.py'
adding 'textstat/backend/metrics/_smog_index.py'
adding 'textstat/backend/metrics/_spache_readability.py'
adding 'textstat/backend/metrics/_syllables_per_word.py'
adding 'textstat/backend/metrics/_szigriszt_pazos.py'
adding 'textstat/backend/metrics/_text_standard.py'
adding 'textstat/backend/metrics/_wiener_sachtextformel.py'
adding 'textstat/backend/metrics/_words_per_sentence.py'
adding 'textstat/backend/selections/__init__.py'
adding 'textstat/backend/selections/_list_difficult_words.py'
adding 'textstat/backend/selections/_list_words.py'
adding 'textstat/backend/selections/_set_difficult_words.py'
adding 'textstat/backend/transformations/__init__.py'
adding 'textstat/backend/transformations/_remove_punctuation.py'
adding 'textstat/backend/utils/__init__.py'
adding 'textstat/backend/utils/_get_cmudict.py'
adding 'textstat/backend/utils/_get_grade_suffix.py'
adding 'textstat/backend/utils/_get_lang_cfg.py'
adding 'textstat/backend/utils/_get_lang_easy_words.py'
adding 'textstat/backend/utils/_get_lang_root.py'
adding 'textstat/backend/utils/_get_pyphen.py'
adding 'textstat/backend/utils/_typed_cache.py'
adding 'textstat/backend/utils/constants.py'
adding 'textstat/backend/validations/__init__.py'
adding 'textstat/backend/validations/_is_difficult_word.py'
adding 'textstat/resources/en/easy_words.txt'
adding 'textstat/resources/es/easy_words.txt'
adding 'textstat-0.7.7.dist-info/licenses/LICENSE'
adding 'textstat-0.7.7.dist-info/METADATA'
adding 'textstat-0.7.7.dist-info/WHEEL'
adding 'textstat-0.7.7.dist-info/top_level.txt'
adding 'textstat-0.7.7.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
[1m[92mSuccessfully built [4mtextstat-0.7.7-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for textstat-0.7.7-py3-none-any.whl
  - cmudict not installed
```

### Additional context

nixpkgs rev being used is 3b9f00d7a7bf68acd4c4abb9d43695afb04e03a5

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.16.1-zen1, NixOS, 25.11 (Xantusia), 25.11.20250819.2007595`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/racci/.config/nix/nix.conf:/nix/store/r8jq1rginj1qc4yrpjgl8a3r0b254n49-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/racci/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/racci/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/racci/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/gzla1q2xfin7r8gnwpfdskhrihcig6l4-lix-2.93.3/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/pxnx7dbr0pz3qpgw2r315wdbb00afdw7-source`

### Notify maintainers

@Aleksanaa 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/437063
