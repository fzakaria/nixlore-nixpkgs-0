From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fnv-hash-fast: 2.0.2 -> 2.0.3
Date: Sun, 17 May 2026 14:22:26 +0000
Message-ID: <521257.c4470969045@nixpkgs.nixlore.dev>
In-Reply-To: <521257@nixpkgs.nixlore.dev>
References: <521257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521257#issuecomment-4470969045
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
copying path '/nix/store/1gazrl8fvjknwhhq54zk42fghpd88d96-source' from 'https://cache.nixos.org'...
copying path '/nix/store/z23ndxvmwjy1h918rmbixkkrvsymyjv4-python3.14-aiohomematic-test-support-2026.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/ydahhr8vayk5ndipwp4ch0r86fp1lkvz-manifest-check-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2' from 'https://build1.darmstadt.ccc.de'...
copying path '/nix/store/cizyih2mkz83mr7mhp5pnngxk6an49an-python3.14-aiohomematic-2026.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/n4svr8jg1y6x1vhz81m8fq4ymglpiba0-python3.14-aiohomematic-config-2026.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/8rw6fmz4i0pqn84ijlfsflx9r6afrm91-python3.14-pytest-homeassistant-custom-component-0.13.331' from 'https://build1.darmstadt.ccc.de'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing manifest-check-hook
Using manifestCheckPhase
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/1gazrl8fvjknwhhq54zk42fghpd88d96-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/test_week_profile_sensor.py"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/d8las0qplvj3qz7ii74ng0xkqfbgmv1d-python3.14-SukramJ-homematicip_local-2.6.0
checking for references to /build/ in /nix/store/d8las0qplvj3qz7ii74ng0xkqfbgmv1d-python3.14-SukramJ-homematicip_local-2.6.0...
patching script interpreter paths in /nix/store/d8las0qplvj3qz7ii74ng0xkqfbgmv1d-python3.14-SukramJ-homematicip_local-2.6.0
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: manifestCheckPhase
Executing manifestCheckPhase
Checking manifests ./custom_components/homematicip_local/manifest.json
Finished executing manifestCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_async_validate_config_and_get_system_information\)
============================= test session starts ==============================
platform linux -- Python 3.14.3, pytest-9.0.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
testpaths: tests
plugins: homeassistant-custom-component-0.13.331, anyio-4.13.0, asyncio-1.3.0, socket-0.7.0, requests-mock-1.12.1, respx-0.22.0, syrupy-5.1.0
asyncio: mode=Mode.AUTO, debug=False, asyncio_default_fixture_loop_scope=function, asyncio_default_test_loop_scope=function
collected 552 items / 1 deselected / 551 selected                              

tests/contract/test_set_schedule_service_contract.py ................... [  3%]
...                                                                      [  3%]
tests/test_backup.py ..........................                          [  8%]
tests/test_binary_sensor.py ..                                           [  9%]
tests/test_check_flow_translations.py ..................                 [ 12%]
tests/test_climate_schedule_services.py ........                         [ 13%]
tests/test_config_flow.py .............................................. [ 22%]
............................E.                                           [ 27%]
tests/test_device_action.py ...                                          [ 27%]
tests/test_device_trigger.py ...                                         [ 28%]
tests/test_diagnostics.py .                                              [ 28%]
tests/test_entity_helper.py ......                                       [ 29%]
tests/test_init.py ........                                              [ 31%]
tests/test_init_extra.py ....                                            [ 31%]
tests/test_light.py .................................................... [ 41%]
.............................                                            [ 46%]
tests/test_logbook.py ........                                           [ 48%]
tests/test_mqtt.py ....                                                  [ 48%]
tests/test_panel.py ......                                               [ 49%]
tests/test_repairs.py ..                                                 [ 50%]
tests/test_schedule_ccu_raw_data.py ..............                       [ 52%]
tests/test_schedule_end_to_end.py ..........                             [ 54%]
tests/test_sensor.py ..                                                  [ 54%]
tests/test_services.py ..                                                [ 55%]
tests/test_services_handlers.py ........................................ [ 62%]
...............                                                          [ 65%]
tests/test_set_schedule_service.py .........                             [ 66%]
tests/test_smoke.py .                                                    [ 67%]
tests/test_support.py ...........                                        [ 69%]
tests/test_switch.py ..                                                  [ 69%]
tests/test_update.py ................................................... [ 78%]
....                                                                     [ 79%]
tests/test_websocket_api.py ............................................ [ 87%]
...............................                                          [ 93%]
tests/test_websocket_api_panel.py .............................          [ 98%]
tests/test_week_profile_sensor.py .........                              [100%]

==================================== ERRORS ====================================
_________ ERROR at teardown of TestReauthFlow.test_reauth_flow_success _________

expected_lingering_tasks = False, expected_lingering_timers = False

    @pytest_asyncio.fixture(autouse=True)
    def verify_cleanup(
        expected_lingering_tasks: bool,
        expected_lingering_timers: bool,
    ) -> Generator[None]:
        """Verify that the test has cleaned up resources correctly.
    
        This fixture requires the event loop to be stopped.
        It therefore cannot be an async fixture.
    
        Use @pytest_asyncio.fixture to make sure the correct event loop is set
        regardless before calling the fixture.
        """
        event_loop = asyncio.get_event_loop()
        threads_before = frozenset(threading.enumerate())
        tasks_before = asyncio.all_tasks(event_loop)
        yield
    
        event_loop.run_until_complete(event_loop.shutdown_default_executor())
    
        if len(INSTANCES) >= 2:
            count = len(INSTANCES)
            for inst in INSTANCES:
                inst.stop()
            pytest.exit(f"Detected non stopped instances ({count}), aborting test run")
    
        # Warn and clean-up lingering tasks and timers
        # before moving on to the next test.
        tasks = asyncio.all_tasks(event_loop) - tasks_before
        for task in tasks:
            if expected_lingering_tasks:
                _LOGGER.warning("Lingering task after test %r", task)
            else:
                pytest.fail(f"Lingering task after test {task!r}")
            task.cancel()
        if tasks:
            event_loop.run_until_complete(asyncio.wait(tasks))
    
        for handle in get_scheduled_timer_handles(event_loop):
            if not handle.cancelled():
                with long_repr_strings():
                    if expected_lingering_timers:
                        _LOGGER.warning("Lingering timer after test %r", handle)
                    elif handle._args and isinstance(job := handle._args[-1], HassJob):
                        if job.cancel_on_shutdown:
                            continue
                        pytest.fail(f"Lingering timer after job {job!r}")
                    else:
                        pytest.fail(f"Lingering timer after test {handle!r}")
                    handle.cancel()
    
        # Verify no threads where left behind.
        threads = frozenset(threading.enumerate()) - threads_before
        for thread in threads:
            assert (
                isinstance(thread, threading._DummyThread)
                or thread.name.startswith("waitpid-")
                or "_run_safe_shutdown_loop" in thread.name
            )
    
        try:
            # Verify the default time zone has been restored
            assert dt_util.DEFAULT_TIME_ZONE is datetime.UTC
        finally:
            # Restore the default time zone to not break subsequent tests
            dt_util.DEFAULT_TIME_ZONE = datetime.UTC
    
        try:
            # Verify respx.mock has been cleaned up
            assert not respx.mock.routes, (
                "respx.mock routes not cleaned up, maybe the test needs to be decorated with @respx.mock"
            )
        finally:
            # Clear mock routes not break subsequent tests
            respx.mock.clear()
    
        try:
            # Verify no socket connections were attempted
>           assert not HASocketBlockedError.instances, "the test opens sockets"
E           AssertionError: the test opens sockets
E           assert not [HASocketBlockedError('A test tried to use socket.socket.')]
E            +  where [HASocketBlockedError('A test tried to use socket.socket.')] = HASocketBlockedError.instances

/nix/store/8rw6fmz4i0pqn84ijlfsflx9r6afrm91-python3.14-pytest-homeassistant-custom-component-0.13.331/lib/python3.14/site-packages/pytest_homeassistant_custom_component/plugins.py:468: AssertionError
---------------------------- Captured stderr setup -----------------------------
INFO:homeassistant.loader:Loaded homeassistant from homeassistant.components.homeassistant
------------------------------ Captured log setup ------------------------------
INFO     homeassistant.loader:loader.py:785 Loaded homeassistant from homeassistant.components.homeassistant
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded homematicip_local from custom_components.homematicip_local
WARNING:homeassistant.loader:We found a custom integration homematicip_local which has not been tested by Home Assistant. This component might cause stability problems, be sure to disable it if you experience issues with Home Assistant
INFO:homeassistant.setup:Setting up homematicip_local
INFO:custom_components.homematicip_local:Migration to version 17 successful
ERROR:homeassistant.config_entries:Error setting up entry Mock Title for homematicip_local
Traceback (most recent call last):
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/config_entries.py", line 787, in __async_setup_with_context
    result = await component.async_setup_entry(hass, self)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/custom_components/homematicip_local/__init__.py", line 166, in async_setup_entry
    control = await ControlConfig(
              ^^^^^^^^^^^^^^^^^^^^
    ...<5 lines>...
    ).create_control_unit()
    ^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/custom_components/homematicip_local/control_unit.py", line 1173, in create_control_unit
    return await ControlUnit.async_create(control_config=self)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/custom_components/homematicip_local/control_unit.py", line 180, in async_create
    central = await control_config.create_central()
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/custom_components/homematicip_local/control_unit.py", line 1140, in create_central
    client_session=aiohttp_client.async_get_clientsession(self.hass),
                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/helpers/aiohttp_client.py", line 230, in async_get_clientsession
    session = _async_create_clientsession(
        hass,
    ...<3 lines>...
        ssl_cipher=ssl_cipher,
    )
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/helpers/aiohttp_client.py", line 293, in _async_create_clientsession
    connector=_async_get_connector(hass, verify_ssl, family, ssl_cipher),
              ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/helpers/aiohttp_client.py", line 479, in _async_get_connector
    resolver=_async_get_or_create_resolver(hass),
             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/helpers/singleton.py", line 56, in wrapped
    hass.data[data_key] = func(hass)
                          ~~~~^^^^^^
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/helpers/aiohttp_client.py", line 496, in _async_get_or_create_resolver
    resolver = _async_make_resolver(hass)
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/helpers/aiohttp_client.py", line 507, in _async_make_resolver
    return HassAsyncDNSResolver(async_zeroconf=zeroconf.async_get_async_zeroconf(hass))
                                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/components/zeroconf/__init__.py", line 87, in async_get_async_zeroconf
    return _async_get_instance(hass)
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/components/zeroconf/__init__.py", line 94, in _async_get_instance
    zeroconf = HaZeroconf(**_async_get_zc_args(hass))
  File "/nix/store/2g8zshhdwns9jnx8g1vf5sppz7v4hzx0-python3.14-zeroconf-0.148.0/lib/python3.14/site-packages/zeroconf/_core.py", line 182, in __init__
    listen_socket, respond_sockets = create_sockets(interfaces, unicast, ip_version, apple_p2p=apple_p2p)
                                     ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/2g8zshhdwns9jnx8g1vf5sppz7v4hzx0-python3.14-zeroconf-0.148.0/lib/python3.14/site-packages/zeroconf/_utils/net.py", line 451, in create_sockets
    listen_socket = new_socket(bind_addr=("",), ip_version=ip_version, apple_p2p=apple_p2p)
  File "/nix/store/2g8zshhdwns9jnx8g1vf5sppz7v4hzx0-python3.14-zeroconf-0.148.0/lib/python3.14/site-packages/zeroconf/_utils/net.py", line 275, in new_socket
    s = socket.socket(socket_family, socket.SOCK_DGRAM)
  File "/nix/store/2a9kpdd7iv6j2ys7fjhxk761g9q0fx3m-python3.14-pytest-socket-0.7.0/lib/python3.14/site-packages/pytest_socket.py", line 89, in __new__
    raise SocketBlockedError()
pytest_homeassistant_custom_component.plugins.HASocketBlockedError: A test tried to use socket.socket.
------------------------------ Captured log call -------------------------------
INFO     homeassistant.loader:loader.py:785 Loaded homematicip_local from custom_components.homematicip_local
WARNING  homeassistant.loader:loader.py:700 We found a custom integration homematicip_local which has not been tested by Home Assistant. This component might cause stability problems, be sure to disable it if you experience issues with Home Assistant
INFO     homeassistant.setup:setup.py:393 Setting up homematicip_local
INFO     custom_components.homematicip_local:__init__.py:444 Migration to version 17 successful
ERROR    homeassistant.config_entries:config_entries.py:888 Error setting up entry Mock Title for homematicip_local
Traceback (most recent call last):
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/config_entries.py", line 787, in __async_setup_with_context
    result = await component.async_setup_entry(hass, self)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/custom_components/homematicip_local/__init__.py", line 166, in async_setup_entry
    control = await ControlConfig(
              ^^^^^^^^^^^^^^^^^^^^
    ...<5 lines>...
    ).create_control_unit()
    ^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/custom_components/homematicip_local/control_unit.py", line 1173, in create_control_unit
    return await ControlUnit.async_create(control_config=self)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/custom_components/homematicip_local/control_unit.py", line 180, in async_create
    central = await control_config.create_central()
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/custom_components/homematicip_local/control_unit.py", line 1140, in create_central
    client_session=aiohttp_client.async_get_clientsession(self.hass),
                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/helpers/aiohttp_client.py", line 230, in async_get_clientsession
    session = _async_create_clientsession(
        hass,
    ...<3 lines>...
        ssl_cipher=ssl_cipher,
    )
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/helpers/aiohttp_client.py", line 293, in _async_create_clientsession
    connector=_async_get_connector(hass, verify_ssl, family, ssl_cipher),
              ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/helpers/aiohttp_client.py", line 479, in _async_get_connector
    resolver=_async_get_or_create_resolver(hass),
             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/helpers/singleton.py", line 56, in wrapped
    hass.data[data_key] = func(hass)
                          ~~~~^^^^^^
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/helpers/aiohttp_client.py", line 496, in _async_get_or_create_resolver
    resolver = _async_make_resolver(hass)
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/helpers/aiohttp_client.py", line 507, in _async_make_resolver
    return HassAsyncDNSResolver(async_zeroconf=zeroconf.async_get_async_zeroconf(hass))
                                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/components/zeroconf/__init__.py", line 87, in async_get_async_zeroconf
    return _async_get_instance(hass)
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/components/zeroconf/__init__.py", line 94, in _async_get_instance
    zeroconf = HaZeroconf(**_async_get_zc_args(hass))
  File "/nix/store/2g8zshhdwns9jnx8g1vf5sppz7v4hzx0-python3.14-zeroconf-0.148.0/lib/python3.14/site-packages/zeroconf/_core.py", line 182, in __init__
    listen_socket, respond_sockets = create_sockets(interfaces, unicast, ip_version, apple_p2p=apple_p2p)
                                     ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/2g8zshhdwns9jnx8g1vf5sppz7v4hzx0-python3.14-zeroconf-0.148.0/lib/python3.14/site-packages/zeroconf/_utils/net.py", line 451, in create_sockets
    listen_socket = new_socket(bind_addr=("",), ip_version=ip_version, apple_p2p=apple_p2p)
  File "/nix/store/2g8zshhdwns9jnx8g1vf5sppz7v4hzx0-python3.14-zeroconf-0.148.0/lib/python3.14/site-packages/zeroconf/_utils/net.py", line 275, in new_socket
    s = socket.socket(socket_family, socket.SOCK_DGRAM)
  File "/nix/store/2a9kpdd7iv6j2ys7fjhxk761g9q0fx3m-python3.14-pytest-socket-0.7.0/lib/python3.14/site-packages/pytest_socket.py", line 89, in __new__
    raise SocketBlockedError()
pytest_homeassistant_custom_component.plugins.HASocketBlockedError: A test tried to use socket.socket.
--------------------------- Captured stderr teardown ---------------------------
ERROR:pytest_homeassistant_custom_component.plugins:Socket opened during test
Traceback (most recent call last):
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/config_entries.py", line 787, in __async_setup_with_context
    result = await component.async_setup_entry(hass, self)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/custom_components/homematicip_local/__init__.py", line 166, in async_setup_entry
    control = await ControlConfig(
              ^^^^^^^^^^^^^^^^^^^^
    ...<5 lines>...
    ).create_control_unit()
    ^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/custom_components/homematicip_local/control_unit.py", line 1173, in create_control_unit
    return await ControlUnit.async_create(control_config=self)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/custom_components/homematicip_local/control_unit.py", line 180, in async_create
    central = await control_config.create_central()
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/custom_components/homematicip_local/control_unit.py", line 1140, in create_central
    client_session=aiohttp_client.async_get_clientsession(self.hass),
                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/helpers/aiohttp_client.py", line 230, in async_get_clientsession
    session = _async_create_clientsession(
        hass,
    ...<3 lines>...
        ssl_cipher=ssl_cipher,
    )
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/helpers/aiohttp_client.py", line 293, in _async_create_clientsession
    connector=_async_get_connector(hass, verify_ssl, family, ssl_cipher),
              ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/helpers/aiohttp_client.py", line 479, in _async_get_connector
    resolver=_async_get_or_create_resolver(hass),
             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/helpers/singleton.py", line 56, in wrapped
    hass.data[data_key] = func(hass)
                          ~~~~^^^^^^
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/helpers/aiohttp_client.py", line 496, in _async_get_or_create_resolver
    resolver = _async_make_resolver(hass)
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/helpers/aiohttp_client.py", line 507, in _async_make_resolver
    return HassAsyncDNSResolver(async_zeroconf=zeroconf.async_get_async_zeroconf(hass))
                                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/components/zeroconf/__init__.py", line 87, in async_get_async_zeroconf
    return _async_get_instance(hass)
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/components/zeroconf/__init__.py", line 94, in _async_get_instance
    zeroconf = HaZeroconf(**_async_get_zc_args(hass))
  File "/nix/store/2g8zshhdwns9jnx8g1vf5sppz7v4hzx0-python3.14-zeroconf-0.148.0/lib/python3.14/site-packages/zeroconf/_core.py", line 182, in __init__
    listen_socket, respond_sockets = create_sockets(interfaces, unicast, ip_version, apple_p2p=apple_p2p)
                                     ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/2g8zshhdwns9jnx8g1vf5sppz7v4hzx0-python3.14-zeroconf-0.148.0/lib/python3.14/site-packages/zeroconf/_utils/net.py", line 451, in create_sockets
    listen_socket = new_socket(bind_addr=("",), ip_version=ip_version, apple_p2p=apple_p2p)
  File "/nix/store/2g8zshhdwns9jnx8g1vf5sppz7v4hzx0-python3.14-zeroconf-0.148.0/lib/python3.14/site-packages/zeroconf/_utils/net.py", line 275, in new_socket
    s = socket.socket(socket_family, socket.SOCK_DGRAM)
  File "/nix/store/2a9kpdd7iv6j2ys7fjhxk761g9q0fx3m-python3.14-pytest-socket-0.7.0/lib/python3.14/site-packages/pytest_socket.py", line 89, in __new__
    raise SocketBlockedError()
pytest_homeassistant_custom_component.plugins.HASocketBlockedError: A test tried to use socket.socket.
---------------------------- Captured log teardown -----------------------------
ERROR    pytest_homeassistant_custom_component.plugins:plugins.py:471 Socket opened during test
Traceback (most recent call last):
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/config_entries.py", line 787, in __async_setup_with_context
    result = await component.async_setup_entry(hass, self)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/custom_components/homematicip_local/__init__.py", line 166, in async_setup_entry
    control = await ControlConfig(
              ^^^^^^^^^^^^^^^^^^^^
    ...<5 lines>...
    ).create_control_unit()
    ^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/custom_components/homematicip_local/control_unit.py", line 1173, in create_control_unit
    return await ControlUnit.async_create(control_config=self)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/custom_components/homematicip_local/control_unit.py", line 180, in async_create
    central = await control_config.create_central()
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/custom_components/homematicip_local/control_unit.py", line 1140, in create_central
    client_session=aiohttp_client.async_get_clientsession(self.hass),
                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/helpers/aiohttp_client.py", line 230, in async_get_clientsession
    session = _async_create_clientsession(
        hass,
    ...<3 lines>...
        ssl_cipher=ssl_cipher,
    )
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/helpers/aiohttp_client.py", line 293, in _async_create_clientsession
    connector=_async_get_connector(hass, verify_ssl, family, ssl_cipher),
              ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/helpers/aiohttp_client.py", line 479, in _async_get_connector
    resolver=_async_get_or_create_resolver(hass),
             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/helpers/singleton.py", line 56, in wrapped
    hass.data[data_key] = func(hass)
                          ~~~~^^^^^^
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/helpers/aiohttp_client.py", line 496, in _async_get_or_create_resolver
    resolver = _async_make_resolver(hass)
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/helpers/aiohttp_client.py", line 507, in _async_make_resolver
    return HassAsyncDNSResolver(async_zeroconf=zeroconf.async_get_async_zeroconf(hass))
                                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/components/zeroconf/__init__.py", line 87, in async_get_async_zeroconf
    return _async_get_instance(hass)
  File "/nix/store/niqs985q0hmbfrk5qq677bsw41d1jax1-homeassistant-2026.5.2/lib/python3.14/site-packages/homeassistant/components/zeroconf/__init__.py", line 94, in _async_get_instance
    zeroconf = HaZeroconf(**_async_get_zc_args(hass))
  File "/nix/store/2g8zshhdwns9jnx8g1vf5sppz7v4hzx0-python3.14-zeroconf-0.148.0/lib/python3.14/site-packages/zeroconf/_core.py", line 182, in __init__
    listen_socket, respond_sockets = create_sockets(interfaces, unicast, ip_version, apple_p2p=apple_p2p)
                                     ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/2g8zshhdwns9jnx8g1vf5sppz7v4hzx0-python3.14-zeroconf-0.148.0/lib/python3.14/site-packages/zeroconf/_utils/net.py", line 451, in create_sockets
    listen_socket = new_socket(bind_addr=("",), ip_version=ip_version, apple_p2p=apple_p2p)
  File "/nix/store/2g8zshhdwns9jnx8g1vf5sppz7v4hzx0-python3.14-zeroconf-0.148.0/lib/python3.14/site-packages/zeroconf/_utils/net.py", line 275, in new_socket
    s = socket.socket(socket_family, socket.SOCK_DGRAM)
  File "/nix/store/2a9kpdd7iv6j2ys7fjhxk761g9q0fx3m-python3.14-pytest-socket-0.7.0/lib/python3.14/site-packages/pytest_socket.py", line 89, in __new__
    raise SocketBlockedError()
pytest_homeassistant_custom_component.plugins.HASocketBlockedError: A test tried to use socket.socket.
=============================== warnings summary ===============================
tests/helper.py:177
  /build/source/tests/helper.py:177: SyntaxWarning: 'return' in a 'finally' block
    return data_point

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_config_flow.py::TestReauthFlow::test_reauth_flow_success - AssertionError: the test opens sockets
====== 551 passed, 1 deselected, 1 warning, 1 error in 117.82s (0:01:57) =======
```
cc @dotlambda

I assume this is the race I was seeing the other day.
