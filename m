From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Tue, 17 Feb 2026 10:01:37 +0000
Message-ID: <491124.r3812701152@nixpkgs.nixlore.dev>
In-Reply-To: <491124@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#pullrequestreview-3812701152
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the issue with CI/nixpkgs-review-gha. The build fails when compiling whisper-cpp. I had a look at the package declaration in nixpkgs and there is this:

https://github.com/NixOS/nixpkgs/blob/a82ccc39b39b621151d6732718e3e250109076fa/pkgs/by-name/wh/whisper-cpp/package.nix#L140-L144

Maybe we're hitting that on GHA runners.
