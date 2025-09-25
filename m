From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ieda: 0-unstable-2025-06-30 -> 0.1.0-unstable-2025-09-10
Date: Thu, 25 Sep 2025 15:29:42 +0000
Message-ID: <441702.c3334736465@nixpkgs.nixlore.dev>
In-Reply-To: <441702@nixpkgs.nixlore.dev>
References: <441702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441702#issuecomment-3334736465
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested on an aarch64-linux machine without sandbox and the test is working. It seems like it's the same issue with https://github.com/NixOS/nixpkgs/pull/417811 and the upstream issue https://github.com/microsoft/onnxruntime/issues/10038 is not fixed yet. Disable the check on aarch64 should be fine. Could you please update tbb and run `nixpkgs-review` one more time?
