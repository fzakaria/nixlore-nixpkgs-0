From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: fix CUDAExecutionProvider loading error
Date: Wed, 01 Jul 2026 00:53:19 +0000
Message-ID: <536479.c4849238651@nixpkgs.nixlore.dev>
In-Reply-To: <536479@nixpkgs.nixlore.dev>
References: <536479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536479#issuecomment-4849238651
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you try to use fetchpatch on the upstream commit? If it doesn't apply, then sure, let's keep it vendored for now.

Yeah, the two commits (548ab6e and fc7a9f0) these changes are in upstream contain a whole bunch of unrelated changes that we wouldn't want to bring in, even if they applied cleanly.
