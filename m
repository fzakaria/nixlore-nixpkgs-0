From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opensearch-py: fix build by cherrypicking upstream fix commit
Date: Thu, 28 Aug 2025 15:26:03 +0000
Message-ID: <437778.c3233968077@nixpkgs.nixlore.dev>
In-Reply-To: <437778@nixpkgs.nixlore.dev>
References: <437778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437778#issuecomment-3233968077
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is causing my `open-webui` to fail.

open-webui would still fail after merging this PR due to a recent upgrade to `python3Packages.rapidocr-onnxruntime`. Haven't got a chance to look into that further, but a quick glance shows open-webui may only be compatible with 1.4.4 and not the upgraded 3.x.
