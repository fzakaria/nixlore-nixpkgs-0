From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.27.1 -> 1.28.0
Date: Wed, 29 Jul 2026 11:39:48 +0000
Message-ID: <547007.c5117229492@nixpkgs.nixlore.dev>
In-Reply-To: <547007@nixpkgs.nixlore.dev>
References: <547007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547007#issuecomment-5117229492
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO you should keep both. `onnxruntime` is a Microsoft product while `onnx` is the standard/library. However that's just my observation and if you're deep into onnx and know what you're doing, go ahead! 😁

Yes, they are indeed distinct, but as `onnxruntime` depends on `onnx`, it's not unreasonable to bump them together.
