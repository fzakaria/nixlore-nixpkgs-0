From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-node-exporter: fix tag
Date: Tue, 23 Dec 2025 02:28:46 +0000
Message-ID: <472523.c3684823778@nixpkgs.nixlore.dev>
In-Reply-To: <472523@nixpkgs.nixlore.dev>
References: <472523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472523#issuecomment-3684823778
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472523
- Attribute: `prometheus-node-exporter`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).prometheus-node-exporter.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/kmz9n4slc6qpgkrnnwhr8j1ajhvhqk1f-source.drv
building '/nix/store/kmz9n4slc6qpgkrnnwhr8j1ajhvhqk1f-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/prometheus/node_exporter/archive/refs/tags/v1.10.2.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 380242   0 380242   0     0 650000     0  --:--:-- --:--:-- --:--:--  1365k
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).prometheus-node-exporter'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
node_exporter>       --[no-]collector.ntp       Enable the ntp collector (default: disabled).
node_exporter>       --[no-]collector.nvme      Enable the nvme collector (default: enabled).
node_exporter>       --[no-]collector.os        Enable the os collector (default: enabled).
node_exporter>       --[no-]collector.pcidevice
node_exporter>                                  Enable the pcidevice collector (default:
node_exporter>                                  disabled).
node_exporter>       --[no-]collector.perf      Enable the perf collector (default: disabled).
node_exporter>       --[no-]collector.powersupplyclass
node_exporter>                                  Enable the powersupplyclass collector (default:
node_exporter>                                  enabled).
node_exporter>       --[no-]collector.pressure  Enable the pressure collector (default:
node_exporter>                                  enabled).
node_exporter>       --[no-]collector.processes
node_exporter>                                  Enable the processes collector (default:
node_exporter>                                  disabled).
node_exporter>       --[no-]collector.qdisc     Enable the qdisc collector (default: disabled).
node_exporter>       --[no-]collector.rapl      Enable the rapl collector (default: enabled).
node_exporter>       --[no-]collector.runit     Enable the runit collector (default: disabled).
node_exporter>       --[no-]collector.schedstat
node_exporter>                                  Enable the schedstat collector (default:
node_exporter>                                  enabled).
node_exporter>       --[no-]collector.selinux   Enable the selinux collector (default:
node_exporter>                                  enabled).
node_exporter>       --[no-]collector.slabinfo  Enable the slabinfo collector (default:
node_exporter>                                  disabled).
node_exporter>       --[no-]collector.sockstat  Enable the sockstat collector (default:
node_exporter>                                  enabled).
node_exporter>       --[no-]collector.softirqs  Enable the softirqs collector (default:
node_exporter>                                  disabled).
node_exporter>       --[no-]collector.softnet   Enable the softnet collector (default:
node_exporter>                                  enabled).
node_exporter>       --[no-]collector.stat      Enable the stat collector (default: enabled).
node_exporter>       --[no-]collector.supervisord
node_exporter>                                  Enable the supervisord collector (default:
node_exporter>                                  disabled).
node_exporter>       --[no-]collector.swap      Enable the swap collector (default: disabled).
node_exporter>       --[no-]collector.sysctl    Enable the sysctl collector (default:
node_exporter>                                  disabled).
node_exporter>       --[no-]collector.systemd   Enable the systemd collector (default:
node_exporter>                                  disabled).
node_exporter>       --[no-]collector.tapestats
node_exporter>                                  Enable the tapestats collector (default:
node_exporter>                                  enabled).
node_exporter>       --[no-]collector.tcpstat   Enable the tcpstat collector (default:
node_exporter>                                  disabled).
node_exporter>       --[no-]collector.textfile  Enable the textfile collector (default:
node_exporter>                                  enabled).
node_exporter>       --[no-]collector.thermal_zone
node_exporter>                                  Enable the thermal_zone collector (default:
node_exporter>                                  enabled).
node_exporter>       --[no-]collector.time      Enable the time collector (default: enabled).
node_exporter>       --[no-]collector.timex     Enable the timex collector (default: enabled).
node_exporter>       --[no-]collector.udp_queues
node_exporter>                                  Enable the udp_queues collector (default:
node_exporter>                                  enabled).
node_exporter>       --[no-]collector.uname     Enable the uname collector (default: enabled).
node_exporter>       --[no-]collector.vmstat    Enable the vmstat collector (default: enabled).
node_exporter>       --[no-]collector.watchdog  Enable the watchdog collector (default:
node_exporter>                                  enabled).
node_exporter>       --[no-]collector.wifi      Enable the wifi collector (default: disabled).
node_exporter>       --[no-]collector.xfrm      Enable the xfrm collector (default: disabled).
node_exporter>       --[no-]collector.xfs       Enable the xfs collector (default: enabled).
node_exporter>       --[no-]collector.zfs       Enable the zfs collector (default: enabled).
node_exporter>       --[no-]collector.zoneinfo  Enable the zoneinfo collector (default:
node_exporter>                                  disabled).
node_exporter>       --web.telemetry-path="/metrics"
node_exporter>                                  Path under which to expose metrics.
node_exporter>       --[no-]web.disable-exporter-metrics
node_exporter>                                  Exclude metrics about the exporter itself
node_exporter>                                  (promhttp_*, process_*, go_*).
node_exporter>       --web.max-requests=40      Maximum number of parallel scrape requests.
node_exporter>                                  Use 0 to disable.
node_exporter>       --[no-]collector.disable-defaults
node_exporter>                                  Set all collectors to disabled by default.
node_exporter>       --runtime.gomaxprocs=1     The target number of CPUs Go will run on
node_exporter>                                  (GOMAXPROCS) ($GOMAXPROCS)
node_exporter>       --[no-]web.systemd-socket  Use systemd socket activation listeners instead
node_exporter>                                  of port listeners (Linux only).
node_exporter>       --web.listen-address=:9100 ...
node_exporter>                                  Addresses on which to expose metrics and web
node_exporter>                                  interface. Repeatable for multiple addresses.
node_exporter>                                  Examples: `:9100` or `[::1]:9100` for http,
node_exporter>                                  `vsock://:9100` for vsock
node_exporter>       --web.config.file=""       Path to configuration file that can
node_exporter>                                  enable TLS or authentication. See:
node_exporter>                                  https://github.com/prometheus/exporter-toolkit/blob/master/docs/web-configuration.md
node_exporter>       --log.level=info           Only log messages with the given severity or
node_exporter>                                  above. One of: [debug, info, warn, error]
node_exporter>       --log.format=logfmt        Output format of log messages. One of: [logfmt,
node_exporter>                                  json]
node_exporter>       --[no-]version             Show application version.
node_exporter> Successfully managed to find version 1.10.2 in the output of the command /nix/store/8iiq66n2lbdgl1kv2mf18cd7z61ly1q4-node_exporter-1.10.2/bin/node_exporter --version
node_exporter> node_exporter, version 1.10.2 (branch: unknown, revision: unknown)
node_exporter>   build user:       nix@nixpkgs
node_exporter>   build date:       unknown
node_exporter>   go version:       go1.25.4
node_exporter>   platform:         linux/amd64
node_exporter>   tags:             unknown
node_exporter> Finished versionCheckPhase
node_exporter> no Makefile or custom installCheckPhase, doing nothing
```
