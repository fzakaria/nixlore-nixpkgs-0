From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytrydan: 1.0.2 -> 1.0.4
Date: Mon, 03 Aug 2026 15:22:14 +0000
Message-ID: <548138.c5168323329@nixpkgs.nixlore.dev>
In-Reply-To: <548138@nixpkgs.nixlore.dev>
References: <548138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548138#issuecomment-5168323329
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548138`
Commit: `cf032e0607fc0a695804e83b0d33b980928d117e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.v2c

  :white_check_mark: 2 packages built:

- python313Packages.pytrydan
- python314Packages.pytrydan

---

tests.home-assistant-components.v2c
<pre>;5;195m  &#x27;data&#x27;: &quot;TrydanData(ID=&#x27;ABC123&#x27;, charge_state=&lt;ChargeState.CONNECTED_CHARGING: 2&gt;, ready_state=&lt;ReadyState.NOT_READY: 0&gt;, charge_power=1500.27, voltage_installation=230, charge_energy=1.8, charge_mode=None, slave_error=&lt;SlaveCommunicationState.WAITING_WIFI: 4&gt;, charge_time=4355, house_power=0.0, fv_power=0.0, battery_power=0.0, paused=&lt;PauseState.NOT_PAUSED: 0&gt;, locked=&lt;LockState.DISABLED: 0&gt;, timer=&lt;ChargePointTimerState.TIMER_OFF: 0&gt;, intensity=6, dynamic=&lt;DynamicState.DISABLED: 0&gt;, min_intensity=6, max_intensity=16, pause_dynamic=&lt;PauseDynamicState.MODULATING: 0&gt;, light_led=25, logo_led=75, dynamic_power_mode=&lt;DynamicPowerMode.TIMED_POWER_DISABLED_AND_FV_MIN_MODE_SETTED: 2&gt;, contracted_power=4600, firmware_version=&#x27;2.1.7&#x27;, SSID=None, IP=None, signal_status=None)&quot;,
      &#x27;host_status&#x27;: 200,
     ...
    })
=================== 1 failed, 14 passed, 2 warnings in 1.28s ===================</pre>
