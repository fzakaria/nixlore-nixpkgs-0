From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] onnxruntime: add OpenVINO EP support
Date: Thu, 25 Jun 2026 00:37:56 +0000
Message-ID: <527714.c4794812665@nixpkgs.nixlore.dev>
In-Reply-To: <527714@nixpkgs.nixlore.dev>
References: <527714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527714#issuecomment-4794812665
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd appreciate more testing for it, but I think it should be good to merge without causing issues.

My original use-case for this was for a custom fork of opentrack, using my Intel A770 to accelerate head tracking; that works.
For my local immich-machine-learning instance, I'm seeing [this](https://gist.github.com/nekowinston/c5ef275a0af3d51d2620aead5d70028d) error, which seems to be https://github.com/openvinotoolkit/openvino/issues/34330.

I can't check with other GPUs or NPUs if the same issue occurs :thinking:
