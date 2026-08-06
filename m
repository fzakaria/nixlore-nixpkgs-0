From: "ZeroEcks" <ZeroEcks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxruntime: align openvino support with onnxruntime package
Date: Thu, 06 Aug 2026 11:47:16 +0000
Message-ID: <549851.c5204228181@nixpkgs.nixlore.dev>
In-Reply-To: <549851@nixpkgs.nixlore.dev>
References: <549851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549851#issuecomment-5204228181
X-GitHub-Login: ZeroEcks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am realising however, I was debugging an issue in immich-machine-learning (unrelated), which was using openvino anyway... I don't think this dependency is actually required in buildinputs, because it's being pulled in from onnxruntime anyway.

Maybe we should just remove this line in question fully? I am unsure on that front.
