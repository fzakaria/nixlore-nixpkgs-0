From: "theduke" <theduke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad: 2025.10 -> 2025.13
Date: Sat, 18 Oct 2025 23:26:26 +0000
Message-ID: <452301.c3419059890@nixpkgs.nixlore.dev>
In-Reply-To: <452301@nixpkgs.nixlore.dev>
References: <452301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452301#issuecomment-3419059890
X-GitHub-Login: theduke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems this update broke things, @cole-h

Both UI and CLI seem to be unable to communicate with the daemon now.
```
❯ mullvad obfuscation get
Error: gRPC call returned error

Caused by:
    status: Internal, message: "failed to decode Protobuf message: WireguardConstraints.use_multihop: NormalRelaySettings.wireguard_constraints: RelaySettings.endpoint: Settings.relay_settings: invalid wire type: LengthDelimited (expected Varint)", details: [], metadata: MetadataMap { headers: {"content-type": "application/grpc", "date": "Sat, 18 Oct 2025 23:25:56 GMT"} }

Stack backtrace:
   0: <unknown>
   1: <unknown>
   2: <unknown>
   3: <unknown>
   4: <unknown>
   5: __libc_start_call_main
   6: __libc_start_main_alias_1
   7: <unknown>
```
