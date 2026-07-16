From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.26.0 -> 1.27.1
Date: Thu, 16 Jul 2026 20:30:11 +0000
Message-ID: <541892.c4996297303@nixpkgs.nixlore.dev>
In-Reply-To: <541892@nixpkgs.nixlore.dev>
References: <541892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541892#issuecomment-4996297303
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] lerobot fails runtime deps check: `setuptools<81.0.0,>=71.0.0 not satisfied by version 82.0.1`
- [x] seagot has a similar issue: `chardet<6.0.0,>=5.2.0 not satisfied by version 6.0.0.post1`

A couple others succeeded when built in isolation, none of the failures seem to be related to the ONNX runtime version bump.
