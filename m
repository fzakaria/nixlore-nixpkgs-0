From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcc: 0.309.1 -> 0.311.1
Date: Wed, 08 Jul 2026 21:33:48 +0000
Message-ID: <539623.c4919416094@nixpkgs.nixlore.dev>
In-Reply-To: <539623@nixpkgs.nixlore.dev>
References: <539623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539623#issuecomment-4919416094
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
evcc> ok      github.com/evcc-io/evcc/server/eebus    0.014s
evcc> [eebus ] INFO 2026/07/08 21:33:25 Local SKI: 959bb057ca9c143b991093e94627782e321bd1d7
evcc> [eebus ] DEBUG 2026/07/08 21:33:26 mdns: Avahi provider failed, attempting Zeroconf fallback:avahi provider failed to start (interfaces: 1, autoReconnect: false)
evcc> --- FAIL: TestEEBus (0.10s)
evcc>     cs_test.go:40: 
evcc>                 Error Trace:    /build/source/server/eebus/test/cs_test.go:40
evcc>                 Error:          Received unexpected error:
evcc>                                 failed to start mDNS: failed to register _ship._tcp service: could not determine host IP addresses
evcc>                 Test:           TestEEBus
evcc>                 Messages:       instance
evcc> [eebus ] INFO 2026/07/08 21:33:26 Local SKI: 879995d23d659bb9b606978bd07b800c2ec15391
evcc> [eebus ] DEBUG 2026/07/08 21:33:26 mdns: Avahi provider failed, attempting Zeroconf fallback:avahi provider failed to start (interfaces: 1, autoReconnect: false)
evcc> --- FAIL: TestControlBoxGridGuardHeartbeat (0.11s)
evcc>     gridguard_test.go:41: 
evcc>                 Error Trace:    /build/source/server/eebus/test/gridguard_test.go:41
evcc>                 Error:          Received unexpected error:
evcc>                                 failed to start mDNS: failed to register _ship._tcp service: could not determine host IP addresses
evcc>                 Test:           TestControlBoxGridGuardHeartbeat
evcc>                 Messages:       instance
evcc> [eebus ] INFO 2026/07/08 21:33:26 Local SKI: a1cf091a75ca93a3bb32c803c5746ae98548e8d1
evcc> [eebus ] DEBUG 2026/07/08 21:33:26 mdns: Avahi provider failed, attempting Zeroconf fallback:avahi provider failed to start (interfaces: 1, autoReconnect: false)
evcc> --- FAIL: TestShipPairing (0.11s)
evcc>     pairing_test.go:142: 
evcc>                 Error Trace:    /build/source/server/eebus/test/pairing_test.go:142
evcc>                 Error:          Received unexpected error:
evcc>                                 failed to start mDNS: failed to register _ship._tcp service: could not determine host IP addresses
evcc>                 Test:           TestShipPairing
evcc>                 Messages:       instance
evcc> FAIL
evcc> FAIL    github.com/evcc-io/evcc/server/eebus/test       0.486s
evcc> FAIL
```

fails the tests all the same.
