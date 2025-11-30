From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.keeper-pam-webrtc-rs: init at 1.1.6
Date: Sun, 30 Nov 2025 05:30:45 +0000
Message-ID: <460390.rc2573394570@nixpkgs.nixlore.dev>
In-Reply-To: <460390.r3520997549@nixpkgs.nixlore.dev>
References: <460390@nixpkgs.nixlore.dev> <460390.r3520997549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460390#discussion_r2573394570
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keeper_pam_webrtc_rs/default.nix b/pkgs/development/python-modules/keeper_pam_webrtc_rs/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    "tests/test_close_operations.py::TestCloseOperations::test_close_connection_after_peer_connection" # AssertionError: False is not true : Tubes should be connected
> +    "tests/test_ice_restart_and_keepalive.py::TestICERestartAndKeepalive::test_connection_stats_api" # AssertionError: False is not true : Failed to establish connection for stat...
> +    "tests/test_ice_restart_and_keepalive.py::TestICERestartAndKeepalive::test_keepalive_functionality_monitoring" # AssertionError: False is not true : Failed to establish connection for keep...
> +    "tests/test_ice_restart_and_keepalive.py::TestICERestartAndKeepalive::test_manual_ice_restart_api" # AssertionError: False is not true : Failed to establish connection for rest...
> +    "tests/test_metrics_system.py::TestMetricsSystem::test_metrics_integration_with_basic_functionality" # assert True == False
> +    "tests/test_performance.py::TestWebRTCPerformance::test_data_channel_load" # AssertionError: Data channel load test failed due to WebRTC connection fail...
> +    "tests/test_performance.py::TestWebRTCPerformance::test_e2e_echo_flow" # AssertionError: E2E echo flow test failed with exception: E2E WebRTC connec...
> +    "tests/test_performance.py::TestWebRTCFragmentation::test_data_channel_fragmentation" # AssertionError: False is not true : Server offer SDP (decoded) should conta...

One comment
```
    # tests require internet access
```
or similar above all tests should be sufficient
