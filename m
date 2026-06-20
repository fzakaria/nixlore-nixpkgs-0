From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohomeconnect: 0.36.1 -> 0.38.0
Date: Sat, 20 Jun 2026 09:05:17 +0000
Message-ID: <533541.c4757085921@nixpkgs.nixlore.dev>
In-Reply-To: <533541@nixpkgs.nixlore.dev>
References: <533541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533541#issuecomment-4757085921
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533541`
Commit: `7475f331e7261339e0d1186e0980ad79d2b34998`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.home_connect

  :white_check_mark: 2 packages built:

- python313Packages.aiohomeconnect
- python314Packages.aiohomeconnect

---

tests.home-assistant-components.home_connect
<pre>FAILED tests/components/home_connect/test_sensor.py::test_remaining_prog_time_edge_cases[Dishwasher] - assert False
FAILED tests/components/home_connect/test_sensor.py::test_sensors_states[sensor.dishwasher_door-BSH.Common.Status.DoorState-STATUS-BSH.Common.EnumType.DoorState.Locked-locked-Dishwasher] - assert False
FAILED tests/components/home_connect/test_sensor.py::test_sensors_states[sensor.dishwasher_door-BSH.Common.Status.DoorState-STATUS-BSH.Common.EnumType.DoorState.Closed-closed-Dishwasher] - assert False
FAILED tests/components/home_connect/test_sensor.py::test_sensors_states[sensor.dishwasher_door-BSH.Common.Status.DoorState-STATUS-BSH.Common.EnumType.DoorState.Open-open-Dishwasher] - assert False
FAILED tests/components/home_connect/test_sensor.py::test_sensors_states[sensor.dishwasher_door-BSH.Common.Status.DoorState-STATUS-None-unknown-Dishwasher] - assert False
FAILED tests/components/home_connect/test_sensor.py::test_sensors_states[sensor.fridgefreezer_freezer_door_alarm-EVENT_NOT_IN_STATUS_YET_SO_SET_TO_OFF-EVENT--off-FridgeFreezer] - assert False
FAILED tests/components/home_connect/test_sensor.py::test_sensors_states[sensor.fridgefreezer_freezer_door_alarm-Refrigeration.FridgeFreezer.Event.DoorAlarmFreezer-EVENT-BSH.Common.EnumType.EventPresentState.Off-off-FridgeFreezer] - assert False
FAILED tests/components/home_connect/test_sensor.py::test_sensors_states[sensor.fridgefreezer_freezer_door_alarm-Refrigeration.FridgeFreezer.Event.DoorAlarmFreezer-EVENT-BSH.Common.EnumType.EventPresentState.Present-present-FridgeFreezer] - assert False
FAILED tests/components/home_connect/test_sensor.py::test_sensors_states[sensor.fridgefreezer_freezer_door_alarm-Refrigeration.FridgeFreezer.Event.DoorAlarmFreezer-EVENT-BSH.Common.EnumType.EventPresentState.Confirmed-confirmed-FridgeFreezer] - assert False
FAILED tests/components/home_connect/test_sensor.py::test_sensors_states[sensor.fridgefreezer_freezer_door_alarm-Refrigeration.FridgeFreezer.Event.DoorAlarmFreezer-EVENT-None-unknown-FridgeFreezer] - assert False
FAILED tests/components/home_connect/test_sensor.py::test_sensors_states[sensor.coffeemaker_bean_container_empty-EVENT-EVENT_NOT_IN_STATUS_YET_SO_SET_TO_OFF--off-CoffeeMaker] - assert False
FAILED tests/components/home_connect/test_sensor.py::test_sensors_states[sensor.coffeemaker_bean_container_empty-ConsumerProducts.CoffeeMaker.Event.BeanContainerEmpty-EVENT-BSH.Common.EnumType.EventPresentState.Off-off-CoffeeMaker] - assert False
FAILED tests/components/home_connect/test_sensor.py::test_sensors_states[sensor.coffeemaker_bean_container_empty-ConsumerProducts.CoffeeMaker.Event.BeanContainerEmpty-EVENT-BSH.Common.EnumType.EventPresentState.Present-present-CoffeeMaker] - assert False
FAILED tests/components/home_connect/test_sensor.py::test_sensors_states[sensor.coffeemaker_bean_container_empty-ConsumerProducts.CoffeeMaker.Event.BeanContainerEmpty-EVENT-BSH.Common.EnumType.EventPresentState.Confirmed-confirmed-CoffeeMaker] - assert False
FAILED tests/components/home_connect/test_sensor.py::test_sensors_states[sensor.coffeemaker_bean_container_empty-ConsumerProducts.CoffeeMaker.Event.BeanContainerEmpty-EVENT-None-unknown-CoffeeMaker] - assert False
FAILED tests/components/home_connect/test_sensor.py::test_sensor_unit_fetching[Oven-sensor.oven_current_oven_cavity_temperature-Cooking.Oven.Status.CurrentCavityTemperature-\xb0C-None-0] - assert False
FAILED tests/components/home_connect/test_sensor.py::test_sensor_unit_fetching[Oven-sensor.oven_current_oven_cavity_temperature-Cooking.Oven.Status.CurrentCavityTemperature-None-\xb0C-1] - assert False
FAILED tests/components/home_connect/test_sensor.py::test_sensor_unit_fetching_error[Oven-sensor.oven_current_oven_cavity_temperature-Cooking.Oven.Status.CurrentCavityTemperature] - assert False
FAILED tests/components/home_connect/test_sensor.py::test_sensor_unit_fetching_after_rate_limit_error[Oven-sensor.oven_current_oven_cavity_temperature-Cooking.Oven.Status.CurrentCavityTemperature-\xb0C] - assert False
================= 57 failed, 254 passed, 2 warnings in 12.11s ==================</pre>
