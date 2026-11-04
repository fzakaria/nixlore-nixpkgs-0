From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 3.3.5 -> 3.3.6
Date: Wed, 04 Nov 2026 22:34:34 +0000
Message-ID: <583282.c6643875952@nixpkgs.nixlore.dev>
In-Reply-To: <583282@nixpkgs.nixlore.dev>
References: <583282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583282#issuecomment-6643875952
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I don't think our onnxruntime has telemetry anyway.

Couldn't find anything in nixpkgs explicitly disabling it either :thinking: 

For reference, relevant upstream code is:
https://github.com/microsoft/onnxruntime/blob/8c1f2936809a17054d793aeba309c6b0e5236a85/onnxruntime/core/platform/telemetry_1ds.cc#L404
https://github.com/microsoft/onnxruntime/blob/8c1f2936809a17054d793aeba309c6b0e5236a85/onnxruntime/core/platform/telemetry_environment.h#L276-L285
