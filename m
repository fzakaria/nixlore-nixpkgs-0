From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: beszel
Date: Wed, 15 Apr 2026 23:47:21 +0000
Message-ID: <510220.c4256430536@nixpkgs.nixlore.dev>
In-Reply-To: <510220@nixpkgs.nixlore.dev>
References: <510220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510220#issuecomment-4256430536
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    You cut the logs where it gets interesting and it should look like this:
```log
beszel> Running phase: checkPhase
beszel> 2026/04/15 23:21:17 INFO Data directory path=/nix/var/nix/builds/nix-61242-721484610/TestNewWebSocketClient4289130563/001
beszel> 2026/04/15 23:21:17 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:17 INFO Data directory path=/nix/var/nix/builds/nix-61242-721484610/TestWebSocketClient_GetOptions1489619190/001
beszel> 2026/04/15 23:21:17 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:17 INFO Data directory path=/nix/var/nix/builds/nix-61242-721484610/TestWebSocketClient_VerifySignature1955169968/001
beszel> 2026/04/15 23:21:17 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:17 INFO Data directory path=/nix/var/nix/builds/nix-61242-721484610/TestWebSocketClient_HandleHubRequest2486870479/001
beszel> 2026/04/15 23:21:17 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:17 INFO Data directory path=/nix/var/nix/builds/nix-61242-721484610/TestWebSocketClient_Close1548112121/001
beszel> 2026/04/15 23:21:17 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:17 INFO Data directory path=/nix/var/nix/builds/nix-61242-721484610/TestWebSocketClient_ConnectRateLimit2949119231/001
beszel> 2026/04/15 23:21:17 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:17 INFO Data directory path=/nix/var/nix/builds/nix-61242-721484610/TestConnectionManager_NewConnectionManager2934327400/001
beszel> 2026/04/15 23:21:17 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:17 INFO Data directory path=/nix/var/nix/builds/nix-61242-721484610/TestConnectionManager_StateTransitions1883190461/001
beszel> 2026/04/15 23:21:17 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:17 INFO WebSocket connected host=localhost:8080
beszel> 2026/04/15 23:21:17 INFO SSH connection established
beszel> 2026/04/15 23:21:17 WARN Disconnected from hub
beszel> 2026/04/15 23:21:17 INFO Data directory path=/nix/var/nix/builds/nix-61242-721484610/TestConnectionManager_EventHandling1922136100/001
beszel> 2026/04/15 23:21:17 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:17 INFO WebSocket connected host=localhost:8080
beszel> 2026/04/15 23:21:17 INFO SSH connection established
beszel> 2026/04/15 23:21:17 WARN Disconnected from hub
beszel> 2026/04/15 23:21:17 INFO Data directory path=/nix/var/nix/builds/nix-61242-721484610/TestConnectionManager_TickerManagement4231254621/001
beszel> 2026/04/15 23:21:17 WARN WebSocket connection failed err="dial tcp [::1]:8080: connect: connection refused"
beszel> 2026/04/15 23:21:17 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:17 INFO Data directory path=/nix/var/nix/builds/nix-61242-721484610/TestConnectionManager_WebSocketConnectionFlow784390224/001
beszel> 2026/04/15 23:21:17 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:17 INFO Data directory path=/nix/var/nix/builds/nix-61242-721484610/TestConnectionManager_ReconnectionLogic1679659540/001
beszel> 2026/04/15 23:21:17 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:17 WARN Disconnected from hub
beszel> 2026/04/15 23:21:17 INFO Starting SSH server addr="" network=""
beszel> 2026/04/15 23:21:17 INFO Data directory path=/nix/var/nix/builds/nix-61242-721484610/TestConnectionManager_ConnectWithRateLimit594468699/001
beszel> 2026/04/15 23:21:17 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:17 WARN WebSocket connection failed err="dial tcp [::1]:8080: connect: connection refused"
beszel> 2026/04/15 23:21:17 INFO Data directory path=/nix/var/nix/builds/nix-61242-721484610/TestConnectionManager_StartWithInvalidConfig2385818699/001
beszel> 2026/04/15 23:21:17 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:17 INFO Data directory path=/nix/var/nix/builds/nix-61242-721484610/TestConnectionManager_CloseWebSocket1336699271/001
beszel> 2026/04/15 23:21:17 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:17 INFO Data directory path=/nix/var/nix/builds/nix-61242-721484610/TestConnectionManager_ConnectFlow1945077208/001
beszel> 2026/04/15 23:21:17 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:17 INFO Starting SSH server addr="" network=""
beszel> 2026/04/15 23:21:17 INFO Using disk I/O fallback requested=ada0p2 selected=ada0
beszel> 2026/04/15 23:21:17 INFO Using disk I/O fallback requested=nvme0n1p2 selected=nvme0n1
beszel> 2026/04/15 23:21:17 INFO Using disk I/O fallback requested=ada0p2 selected=ada0
beszel> 2026/04/15 23:21:17 INFO Detected disk name=ada0 device=/dev/ada0p2 mount=/ io=ada0 root=true
beszel> 2026/04/15 23:21:17 WARN Partition details not found filesystem=missing-disk
beszel> 2026/04/15 23:21:17 INFO Using disk I/O fallback requested=nvme0n1p2 selected=nvme0n1
beszel> 2026/04/15 23:21:17 INFO Detected disk name=nvme0n1 device=nvme0n1 mount=/ io=nvme0n1 root=true
beszel> 2026/04/15 23:21:17 WARN Using most active device for root I/O; set FILESYSTEM to override device=sda
beszel> 2026/04/15 23:21:17 WARN Root I/O device not detected; set FILESYSTEM to override
beszel> 2026/04/15 23:21:17 INFO Detected disk name=backup device=/dev/sdb1 mount=/mnt/backup io=sdb1 root=false
beszel> 2026/04/15 23:21:17 INFO Detected disk name=archive device=archive mount=/srv/archive io=archive root=false
beszel> 2026/04/15 23:21:17 ERROR Invalid filesystem name=/missing/archive err="file does not exist"
beszel> 2026/04/15 23:21:17 INFO Detected disk name=fast device=/dev/sda1 mount=/mnt/fast io=sda1 root=false
beszel> 2026/04/15 23:21:17 INFO Detected disk name=cold device=archive mount=/srv/archive io=archive root=false
beszel> 2026/04/15 23:21:17 INFO Detected disk name=Archive device=newdisk mount=/extra-filesystems/newdisk__Archive io=newdisk root=false
beszel> 2026/04/15 23:21:17 INFO Using disk I/O fallback requested=nvme0n1p2 selected=nvme0n1
beszel> 2026/04/15 23:21:17 INFO Using disk I/O fallback requested=sd selected=sda
beszel> 2026/04/15 23:21:17 INFO Using disk I/O fallback requested=sd selected=sda
beszel> 2026/04/15 23:21:17 INFO Using disk I/O fallback requested=nda0p2 selected=nda0
beszel> 2026/04/15 23:21:17 INFO Using disk I/O fallback requested=sd selected=sda
beszel> 2026/04/15 23:21:17 ERROR Error getting disk stats name=/mnt/storage err="no such file or directory"
beszel> 2026/04/15 23:21:17 ERROR Error getting disk stats name=/mnt/storage err="no such file or directory"
beszel> 2026/04/15 23:21:17 ERROR Error getting disk stats name=/mnt/storage err="no such file or directory"
beszel> 2026/04/15 23:21:17 WARN Device not found in diskstats name=sda
beszel> 2026/04/15 23:21:17 INFO Docker 24.0.7 is outdated. Upgrade if possible. See https://github.com/henrygd/beszel/issues/58
beszel> 2026/04/15 23:21:17 INFO Docker 24.0.7 is outdated. Upgrade if possible. See https://github.com/henrygd/beszel/issues/58
beszel> 2026/04/15 23:21:17 WARN Bad network delta container=test
beszel> 2026/04/15 23:21:17 WARN Bad network delta container=test
beszel> 2026/04/15 23:21:17 WARN Bad network delta container=test
beszel> 2026/04/15 23:21:17 WARN Ignoring unknown GPU collector collector=bad
beszel> --- FAIL: TestCollectorStartHelpers (0.20s)
beszel>     --- FAIL: TestCollectorStartHelpers/nvidia-smi_collector (0.05s)
beszel>         gpu_test.go:1260:
beszel>                 Error Trace:    /nix/var/nix/builds/nix-61242-721484610/source/agent/gpu_test.go:1260
beszel>                                                         /nix/var/nix/builds/nix-61242-721484610/source/agent/gpu_test.go:1361
beszel>                 Error:          Should be true
beszel>                 Test:           TestCollectorStartHelpers/nvidia-smi_collector
beszel>     --- FAIL: TestCollectorStartHelpers/rocm-smi_collector (0.05s)
beszel>         gpu_test.go:1282:
beszel>                 Error Trace:    /nix/var/nix/builds/nix-61242-721484610/source/agent/gpu_test.go:1282
beszel>                                                         /nix/var/nix/builds/nix-61242-721484610/source/agent/gpu_test.go:1361
beszel>                 Error:          Should be true
beszel>                 Test:           TestCollectorStartHelpers/rocm-smi_collector
beszel>     --- FAIL: TestCollectorStartHelpers/tegrastats_collector (0.05s)
beszel>         gpu_test.go:1306:
beszel>                 Error Trace:    /nix/var/nix/builds/nix-61242-721484610/source/agent/gpu_test.go:1306
beszel>                                                         /nix/var/nix/builds/nix-61242-721484610/source/agent/gpu_test.go:1361
beszel>                 Error:          Max difference between 70 and 0 allowed is 0.1, but difference was 70
beszel>                 Test:           TestCollectorStartHelpers/tegrastats_collector
beszel>     --- FAIL: TestCollectorStartHelpers/nvtop_collector (0.05s)
beszel>         gpu_test.go:1329:
beszel>                 Error Trace:    /nix/var/nix/builds/nix-61242-721484610/source/agent/gpu_test.go:1329
beszel>                                                         /nix/var/nix/builds/nix-61242-721484610/source/agent/gpu_test.go:1361
beszel>                 Error:          Should be true
beszel>                 Test:           TestCollectorStartHelpers/nvtop_collector
beszel> 2026/04/15 23:21:17 WARN nvidia-smi failed, restarting err="exit status 127"
beszel> 2026/04/15 23:21:17 WARN Error collecting GPU data via nvtop err="no valid GPU data found"
beszel> 2026/04/15 23:21:17 WARN tegrastats failed, restarting err="exit status 127"
beszel> 2026/04/15 23:21:17 WARN Error collecting GPU data via nvtop err="invalid character 'o' in literal null (expecting 'u')"
beszel> --- FAIL: TestNewGPUManagerPriorityNvtopFallback (0.15s)
beszel>     gpu_test.go:1387:
beszel>                 Error Trace:    /nix/var/nix/builds/nix-61242-721484610/source/agent/gpu_test.go:1387
beszel>                 Error:          Should be true
beszel>                 Test:           TestNewGPUManagerPriorityNvtopFallback
beszel> 2026/04/15 23:21:17 WARN rocm-smi is deprecated and may be removed in a future release
beszel> 2026/04/15 23:21:17 WARN nvidia-smi failed, restarting err="exit status 127"
beszel> --- FAIL: TestNewGPUManagerPriorityMixedCollectors (0.15s)
beszel>     gpu_test.go:1419:
beszel>                 Error Trace:    /nix/var/nix/builds/nix-61242-721484610/source/agent/gpu_test.go:1419
beszel>                 Error:          Should be true
beszel>                 Test:           TestNewGPUManagerPriorityMixedCollectors
beszel>     gpu_test.go:1420:
beszel>                 Error Trace:    /nix/var/nix/builds/nix-61242-721484610/source/agent/gpu_test.go:1420
beszel>                 Error:          Should be true
beszel>                 Test:           TestNewGPUManagerPriorityMixedCollectors
beszel> 2026/04/15 23:21:17 WARN Failed to initialize NVML err="nvml not supported on this platform"
beszel> 2026/04/15 23:21:17 WARN Error collecting AMD GPU data via rocm-smi err="exit status 127"
beszel> 2026/04/15 23:21:17 WARN Error collecting Intel GPU data; see https://beszel.dev/guide/gpu err="no valid GPU data found"
beszel> --- FAIL: TestNewGPUManagerPriorityNvmlFallbackToNvidiaSmi (0.15s)
beszel>     gpu_test.go:1439:
beszel>                 Error Trace:    /nix/var/nix/builds/nix-61242-721484610/source/agent/gpu_test.go:1439
beszel>                 Error:          Should be true
beszel>                 Test:           TestNewGPUManagerPriorityNvmlFallbackToNvidiaSmi
beszel> 2026/04/15 23:21:17 WARN Ignoring unknown GPU collector collector=bad
beszel> 2026/04/15 23:21:17 WARN Ignoring unknown GPU collector collector=unknown
beszel> 2026/04/15 23:21:17 WARN Failed to initialize NVML err="nvml not supported on this platform"
beszel> 2026/04/15 23:21:17 WARN nvidia-smi failed, restarting err="exit status 127"
beszel> 2026/04/15 23:21:17 WARN tegrastats failed, restarting err="exit status 127"
beszel> 2026/04/15 23:21:18 WARN Invalid net stats. Resetting. sent=11000000000 recv=1000000
beszel> 2026/04/15 23:21:18 WARN Invalid net stats. Resetting. sent=1000000 recv=11000000000
beszel> 2026/04/15 23:21:18 WARN Invalid net stats. Resetting. sent=12000000000 recv=13000000000
beszel> 2026/04/15 23:21:18 INFO SYS_SENSORS path=/custom/path
beszel> 2026/04/15 23:21:18 INFO SYS_SENSORS path=/test/path
beszel> 2026/04/15 23:21:18 WARN Error updating temperatures err="temperature collection timed out"
beszel> 2026/04/15 23:21:18 WARN Data directory not found
beszel> 2026/04/15 23:21:18 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:18 INFO Starting SSH server addr=:45987 network=tcp
beszel> 2026/04/15 23:21:18 INFO SSH connected addr=127.0.0.1:58709
beszel> 2026/04/15 23:21:18 WARN Data directory not found
beszel> 2026/04/15 23:21:18 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:18 INFO Starting SSH server addr=127.0.0.1:45988 network=tcp4
beszel> 2026/04/15 23:21:18 INFO SSH connected addr=127.0.0.1:58710
beszel> 2026/04/15 23:21:18 WARN Data directory not found
beszel> 2026/04/15 23:21:18 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:18 INFO Starting SSH server addr=[::1]:45989 network=tcp6
beszel> 2026/04/15 23:21:18 INFO SSH connected addr=[::1]:58711
beszel> 2026/04/15 23:21:18 WARN Data directory not found
beszel> 2026/04/15 23:21:18 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:18 INFO Starting SSH server addr=/nix/var/nix/builds/nix-61242-721484610/TestStartServer2000946701/001/beszel-test.sock network=unix
beszel> 2026/04/15 23:21:18 INFO SSH connected addr=""
beszel> 2026/04/15 23:21:18 WARN Data directory not found
beszel> 2026/04/15 23:21:18 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:18 INFO Starting SSH server addr=:45987 network=tcp
beszel> 2026/04/15 23:21:18 WARN Invalid SSH key addr=127.0.0.1:58712
beszel> 2026/04/15 23:21:18 WARN Data directory not found
beszel> 2026/04/15 23:21:18 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:18 INFO Starting SSH server addr=:45987 network=tcp
beszel> 2026/04/15 23:21:18 INFO SSH connected addr=127.0.0.1:58713
beszel> 2026/04/15 23:21:18 WARN Data directory not found
beszel> 2026/04/15 23:21:18 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:18 WARN Data directory not found
beszel> 2026/04/15 23:21:18 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:18 WARN Data directory not found
beszel> 2026/04/15 23:21:18 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:18 WARN Data directory not found
beszel> 2026/04/15 23:21:18 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:18 WARN Data directory not found
beszel> 2026/04/15 23:21:18 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:18 WARN Data directory not found
beszel> 2026/04/15 23:21:18 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:18 WARN Data directory not found
beszel> 2026/04/15 23:21:18 WARN Using most active device for root I/O; set FILESYSTEM to override device=disk0
beszel> 2026/04/15 23:21:18 INFO SMART_DEVICES value=/dev/sda:jmb39x-q,0|/dev/nvme0:nvme
beszel> 2026/04/15 23:21:18 INFO SMART_DEVICES value="/dev/sda:sat, /dev/nvme0:nvme"
beszel> 2026/04/15 23:21:18 INFO SMART_DEVICES value=:sat
beszel> 2026/04/15 23:21:18 INFO SMART_DEVICES value="   "
beszel> FAIL
beszel> FAIL    github.com/henrygd/beszel/agent 1.986s
beszel> FAIL
```
We can already see, that the `TestCollectorStartHelpers/nvtop_collector` test is being skipped. I guess since nvidia isn't free and would need to be approved to be run on the servers. The other binaries can be found in nixpkgs and will be resolved on demand?
On Mac thats a different story, since no package is available there. Hence, we skip a few more packages:
```
        "TestCollectorStartHelpers"
        "TestNewGPUManagerPriorityNvtopFallback"
        "TestNewGPUManagerPriorityMixedCollectors"
        "TestNewGPUManagerPriorityNvmlFallbackToNvidiaSmi"
        "TestNewGPUManagerConfiguredCollectorsMustStart"
        "TestNewGPUManagerConfiguredNvmlBypassesCapabilityGate"
        "TestNewGPUManagerJetsonIgnoresCollectorConfig"
```
Thats also what the log lines are telling us...

When this is fixed, another error appears:
```log
beszel> Running phase: checkPhase
beszel> ok      github.com/henrygd/beszel/agent 1.782s
beszel> ok      github.com/henrygd/beszel/agent/deltatracker    0.328s
beszel> ok      github.com/henrygd/beszel/agent/health  0.357s
beszel> ok      github.com/henrygd/beszel/agent/utils   0.331s
beszel> panic: runtime error: invalid memory address or nil pointer dereference
beszel> [signal SIGSEGV: segmentation violation code=0x2 addr=0xb0 pc=0x101467140]
beszel>
beszel> goroutine 38652 [running]:
beszel> github.com/pocketbase/pocketbase/core.(*BaseApp).RecordQuery(0x6d7eee754008, {0x102a41b40?, 0x6d7eee446008?})
beszel>         /nix/var/nix/builds/nix-71066-3105078627/source/vendor/github.com/pocketbase/pocketbase/core/record_query.go:38 +0x70
beszel> github.com/pocketbase/pocketbase/core.(*BaseApp).FindRecordById(0x6d7eee754008, {0x1028b7480?, 0x102a76260?}, {0x6d7eedefeee0, 0xf}, {0x0, 0x0, 0x1015f1d58?})
beszel>         /nix/var/nix/builds/nix-71066-3105078627/source/vendor/github.com/pocketbase/pocketbase/core/record_query.go:223 +0x78
beszel> github.com/henrygd/beszel/internal/hub/systems.(*System).getRecord(0x6d7eee63f0a0)
beszel>         /nix/var/nix/builds/nix-71066-3105078627/source/internal/hub/systems/system.go:347 +0x50
beszel> github.com/henrygd/beszel/internal/hub/systems.(*System).setDown(0x6d7eee63f0a0, {0x102a7d940, 0x6d7eee692550})
beszel>         /nix/var/nix/builds/nix-71066-3105078627/source/internal/hub/systems/system.go:362 +0x94
beszel> github.com/henrygd/beszel/internal/hub/systems.(*System).StartUpdater(0x6d7eee63f0a0)
beszel>         /nix/var/nix/builds/nix-71066-3105078627/source/internal/hub/systems/system.go:88 +0xc4
beszel> created by github.com/henrygd/beszel/internal/hub/systems.(*SystemManager).AddSystem in goroutine 37891
beszel>         /nix/var/nix/builds/nix-71066-3105078627/source/internal/hub/systems/system_manager.go:253 +0x17c
beszel> FAIL    github.com/henrygd/beszel/internal/alerts       63.711s
beszel> FAIL
```
The culprit is this line of code: https://github.com/henrygd/beszel/blob/e5507fa1060ba3d97a9e6ba380db1fe5db401ef0/internal/hub/systems/system.go#L66
It hangs, so we need to tell him to not freak out with something like this:
```nix
  postPatch = ''
    substituteInPlace internal/hub/systems/system.go \
      --replace-fail "func (sys *System) StartUpdater() {" "func (sys *System) StartUpdater() { defer func() { recover() }();"
  '';
```
While it builds now, I am not sure if it will work on MacOS! I don't have a hub at home to connect to. I will have to try it out at work at some point.

@handy-sun would you be comfortable to try patching beszel on your system and see if it works?
