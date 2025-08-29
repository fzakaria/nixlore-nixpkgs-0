From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.grpcio-tools: protoc and runtime version mismatch (5.29.0 vs 6.30.2) in nixos-25.05
Date: Fri, 29 Aug 2025 23:15:54 +0000
Message-ID: <438198.c3238671589@nixpkgs.nixlore.dev>
In-Reply-To: <438198@nixpkgs.nixlore.dev>
References: <438198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438198#issuecomment-3238671589
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And indeed `grpcio-tools` do not use protoc from the derivation inputs but uses bundled version of protobuf repo which in turn uses protoc version 5.29.0: https://github.com/grpc/grpc/tree/v1.71.0/third_party (see protobuf submodule) -> https://github.com/protocolbuffers/protobuf/blob/v29.0/src/google/protobuf/compiler/versions.h#L58

Is there a way to force grpcio-tools not to use the bundled protobuf?
