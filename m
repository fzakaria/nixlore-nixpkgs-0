From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.openwb2mqtt: init at 0.3.1
Date: Sun, 19 Oct 2025 04:48:51 +0000
Message-ID: <453425.c3419212632@nixpkgs.nixlore.dev>
In-Reply-To: <453425@nixpkgs.nixlore.dev>
References: <453425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453425#issuecomment-3419212632
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hoping for an answer to https://github.com/a529987659852/openwb2mqtt/pull/45#issuecomment-3419210803 in order to fix the tests:
```
============================= test session starts ==============================
platform linux -- Python 3.13.7, pytest-8.4.1, pluggy-1.6.0
rootdir: /build/source
plugins: anyio-4.10.0, homeassistant-custom-component-0.13.285, asyncio-1.1.0, socket-0.7.0, requests-mock-1.12.1, respx-0.22.0, syrupy-4.9.1
asyncio: mode=Mode.STRICT, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collected 0 items / 7 errors                                                   

==================================== ERRORS ====================================
__ ERROR collecting custom_components/openwb2mqtt/tests/test_binary_sensor.py __
ImportError while importing test module '/build/source/custom_components/openwb2mqtt/tests/test_binary_sensor.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
custom_components/openwb2mqtt/tests/test_binary_sensor.py:26: in <module>
    from config.custom_components.openwb2mqtt.const import (
E   ModuleNotFoundError: No module named 'config'
_____ ERROR collecting custom_components/openwb2mqtt/tests/test_common.py ______
ImportError while importing test module '/build/source/custom_components/openwb2mqtt/tests/test_common.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
custom_components/openwb2mqtt/tests/test_common.py:10: in <module>
    from config.custom_components.openwb2mqtt.common import (
E   ModuleNotFoundError: No module named 'config'
___ ERROR collecting custom_components/openwb2mqtt/tests/test_config_flow.py ___
ImportError while importing test module '/build/source/custom_components/openwb2mqtt/tests/test_config_flow.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
custom_components/openwb2mqtt/tests/test_config_flow.py:11: in <module>
    from config.custom_components.openwb2mqtt.config_flow import openwbmqttConfigFlow
E   ModuleNotFoundError: No module named 'config'
______ ERROR collecting custom_components/openwb2mqtt/tests/test_init.py _______
ImportError while importing test module '/build/source/custom_components/openwb2mqtt/tests/test_init.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
custom_components/openwb2mqtt/tests/test_init.py:10: in <module>
    from config.custom_components.openwb2mqtt import (
E   ModuleNotFoundError: No module named 'config'
_____ ERROR collecting custom_components/openwb2mqtt/tests/test_number.py ______
ImportError while importing test module '/build/source/custom_components/openwb2mqtt/tests/test_number.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
custom_components/openwb2mqtt/tests/test_number.py:23: in <module>
    from config.custom_components.openwb2mqtt.const import (
E   ModuleNotFoundError: No module named 'config'
_____ ERROR collecting custom_components/openwb2mqtt/tests/test_select.py ______
ImportError while importing test module '/build/source/custom_components/openwb2mqtt/tests/test_select.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
custom_components/openwb2mqtt/tests/test_select.py:20: in <module>
    from config.custom_components.openwb2mqtt.const import (
E   ModuleNotFoundError: No module named 'config'
_____ ERROR collecting custom_components/openwb2mqtt/tests/test_sensor.py ______
ImportError while importing test module '/build/source/custom_components/openwb2mqtt/tests/test_sensor.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
custom_components/openwb2mqtt/tests/test_sensor.py:27: in <module>
    from config.custom_components.openwb2mqtt.const import (
E   ModuleNotFoundError: No module named 'config'
=========================== short test summary info ============================
ERROR custom_components/openwb2mqtt/tests/test_binary_sensor.py
ERROR custom_components/openwb2mqtt/tests/test_common.py
ERROR custom_components/openwb2mqtt/tests/test_config_flow.py
ERROR custom_components/openwb2mqtt/tests/test_init.py
ERROR custom_components/openwb2mqtt/tests/test_number.py
ERROR custom_components/openwb2mqtt/tests/test_select.py
ERROR custom_components/openwb2mqtt/tests/test_sensor.py
!!!!!!!!!!!!!!!!!!! Interrupted: 7 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 7 errors in 0.63s ===============================
```
