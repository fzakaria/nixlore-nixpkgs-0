From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.tesla-fleet-api: 1.2.7 -> 1.4.0
Date: Thu, 25 Dec 2025 10:57:15 +0000
Message-ID: <474061.c3691311801@nixpkgs.nixlore.dev>
In-Reply-To: <474061@nixpkgs.nixlore.dev>
References: <474061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474061#issuecomment-3691311801
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 474061`
Commit: `2e8047a675c6f8e10bad0119721071a2f7c4e28b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.tesla_fleet

  :white_check_mark: 6 packages built:

- home-assistant-component-tests.teslemetry
- home-assistant-component-tests.tessie
- python312Packages.tesla-fleet-api
- python312Packages.tesla-fleet-api.dist
- python313Packages.tesla-fleet-api
- python313Packages.tesla-fleet-api.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.tesla_fleet
<pre>FAILED tests/components/tesla_fleet/test_sensor.py::test_sensors - AssertionError
FAILED tests/components/tesla_fleet/test_sensor.py::test_sensors_restore[sensor.test_battery_level-77-77] - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;state&#x27;
FAILED tests/components/tesla_fleet/test_sensor.py::test_sensors_restore[sensor.test_outside_temperature-30-30] - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;state&#x27;
FAILED tests/components/tesla_fleet/test_sensor.py::test_sensors_restore[sensor.test_time_to_arrival-2024-01-01T00:00:06+00:00-unavailable] - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;state&#x27;
FAILED tests/components/tesla_fleet/test_switch.py::test_switch - AssertionError
FAILED tests/components/tesla_fleet/test_switch.py::test_switch_alt - AssertionError
FAILED tests/components/tesla_fleet/test_switch.py::test_switch_offline - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;state&#x27;
FAILED tests/components/tesla_fleet/test_switch.py::test_switch_services[test_charge-VehicleFleet.charge_start-VehicleFleet.charge_stop] - homeassistant.exceptions.ServiceNotFound: service_not_found
FAILED tests/components/tesla_fleet/test_switch.py::test_switch_services[test_auto_seat_climate_left-VehicleFleet.remote_auto_seat_climate_request-VehicleFleet.remote_auto_seat_climate_request] - homeassistant.exceptions.ServiceNotFound: service_not_found
FAILED tests/components/tesla_fleet/test_switch.py::test_switch_services[test_auto_seat_climate_right-VehicleFleet.remote_auto_seat_climate_request-VehicleFleet.remote_auto_seat_climate_request] - homeassistant.exceptions.ServiceNotFound: service_not_found
FAILED tests/components/tesla_fleet/test_switch.py::test_switch_services[test_auto_steering_wheel_heater-VehicleFleet.remote_auto_steering_wheel_heat_climate_request-VehicleFleet.remote_auto_steering_wheel_heat_climate_request] - homeassistant.exceptions.ServiceNotFound: service_not_found
FAILED tests/components/tesla_fleet/test_switch.py::test_switch_services[test_defrost-VehicleFleet.set_preconditioning_max-VehicleFleet.set_preconditioning_max] - homeassistant.exceptions.ServiceNotFound: service_not_found
FAILED tests/components/tesla_fleet/test_switch.py::test_switch_services[energy_site_storm_watch-EnergySite.storm_mode-EnergySite.storm_mode] - homeassistant.exceptions.ServiceNotFound: service_not_found
FAILED tests/components/tesla_fleet/test_switch.py::test_switch_services[energy_site_allow_charging_from_grid-EnergySite.grid_import_export-EnergySite.grid_import_export] - homeassistant.exceptions.ServiceNotFound: service_not_found
FAILED tests/components/tesla_fleet/test_switch.py::test_switch_services[test_sentry_mode-VehicleFleet.set_sentry_mode-VehicleFleet.set_sentry_mode] - homeassistant.exceptions.ServiceNotFound: service_not_found
FAILED tests/components/tesla_fleet/test_switch.py::test_switch_no_scope - AssertionError: Regex pattern did not match.
FAILED tests/components/tesla_fleet/test_update.py::test_update - AssertionError
FAILED tests/components/tesla_fleet/test_update.py::test_update_alt - AssertionError
FAILED tests/components/tesla_fleet/test_update.py::test_update_services - homeassistant.exceptions.ServiceNotFound: service_not_found
======================== 90 failed, 42 passed in 9.36s =========================</pre>
