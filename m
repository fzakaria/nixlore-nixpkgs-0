From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlogi: 0.6.25 -> 0.9.0
Date: Mon, 09 Nov 2026 17:01:54 +0000
Message-ID: <583471.c6746182641@nixpkgs.nixlore.dev>
In-Reply-To: <583471@nixpkgs.nixlore.dev>
References: <583471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583471#issuecomment-6746182641
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed because of the following:

```nix
[2](https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/42648783278/job/129269279871#step:6:7852)
openlogi> test quiet_pairing_connection_outlives_the_idle_timeout ... ok
openlogi> test an_ipv6_wildcard_endpoint_takes_ipv4_and_ipv6_peers ... FAILED
openlogi> 
openlogi> failures:
openlogi> 
openlogi> ---- an_ipv6_wildcard_endpoint_takes_ipv4_and_ipv6_peers stdout ----
openlogi> Error: HandshakeTimeout
openlogi> 
openlogi> 
openlogi> failures:
openlogi>     an_ipv6_wildcard_endpoint_takes_ipv4_and_ipv6_peers
openlogi> 
openlogi> test result: FAILED. 18 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 10.02s
openlogi> 
openlogi> error: test failed, to rerun pass `-p openlogi-flow --test quic_protocol`
error: Cannot build '/nix/store/g0b3a7c774rw2iiwp7h92ys07762b0gc-openlogi-0.9.0.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/h4xh74xq5m1ipdmvg5zxn09arv6la94i-openlogi-0.9.0
       Last 25 log lines:
       > test oversized_rpc_frame_is_answered_too_large ... ok
       > test promotion_frees_the_pairing_slot_and_keeps_the_connection ... ok
       > test pairing_slot_is_claimed_only_by_completed_handshakes ... ok
       > test rpc_stream_that_never_finishes_times_out ... ok
       > test select_loop_over_stream_accepts_loses_no_request ... ok
       > test trusted_get_peer_info_rpc_round_trips ... ok
       > test untrusted_session_rejects_non_pairing_rpc ... ok
       > test version_disjoint_hello_is_rejected ... ok
       > test wrong_client_pin_fails_tls_authentication ... ok
       > test wrong_server_pin_fails_tls_authentication ... ok
       > test quiet_pairing_connection_outlives_the_idle_timeout ... ok
       > test an_ipv6_wildcard_endpoint_takes_ipv4_and_ipv6_peers ... FAILED
       >
       > failures:
       >
       > ---- an_ipv6_wildcard_endpoint_takes_ipv4_and_ipv6_peers stdout ----
       > Error: HandshakeTimeout
       >
       >
       > failures:
       >     an_ipv6_wildcard_endpoint_takes_ipv4_and_ipv6_peers
       >
       > test result: FAILED. 18 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 10.02s
       >
       > error: test failed, to rerun pass `-p openlogi-flow --test quic_protocol`
```
