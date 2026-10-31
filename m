From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: Cannot build without d3d12 and microsoft-experimental
Date: Sat, 31 Oct 2026 11:58:55 +0000
Message-ID: <581378.c6543072303@nixpkgs.nixlore.dev>
In-Reply-To: <581378@nixpkgs.nixlore.dev>
References: <581378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581378#issuecomment-6543072303
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is really unsupported, but if you want to make your override work, you can simply `mkdir $spirv2dxil` in `postBuild`.
