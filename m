From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openvino*: 2026.4.0 -> 2026.4.1; python3Packages.ai-edge-litert: 2.1.6 -> 2.3.0
Date: Thu, 19 Nov 2026 21:58:56 +0000
Message-ID: <590603.c7023370666@nixpkgs.nixlore.dev>
In-Reply-To: <590603@nixpkgs.nixlore.dev>
References: <590603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590603#issuecomment-7023370666
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - The OV_CPU_MAX_ISA instruction-set cap now works in release builds (previously debug-only) and is modeled as a feature bitmask.
> - Aligned JIT kernel selection with the OV_CPU_MAX_ISA cap so operators produce correct results when the ISA is capped.

One of these is likely the culprit for a numerical test failure in onnxruntime when using the OpenVino EP on x86_64-linux..
