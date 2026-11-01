From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: Cannot build without d3d12 and microsoft-experimental
Date: Sun, 01 Nov 2026 00:14:52 +0000
Message-ID: <581378.c6551032477@nixpkgs.nixlore.dev>
In-Reply-To: <581378@nixpkgs.nixlore.dev>
References: <581378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581378#issuecomment-6551032477
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 4\. This is really unsupported, but if you want to make your override work, you can simply `mkdir $spirv2dxil` in `postBuild`.

Would a PR that adds `mkdir -p $spirv2dxil` to `postInstall` be welcome? That would make the output always exist, the way `$opencl` already does.
