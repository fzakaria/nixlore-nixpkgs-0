From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/immich: nvidia gpu not working
Date: Sat, 18 Jul 2026 15:38:06 +0000
Message-ID: <543096.c5011846614@nixpkgs.nixlore.dev>
In-Reply-To: <543096@nixpkgs.nixlore.dev>
References: <543096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543096#issuecomment-5011846614
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Failed to load library /nix/store/fsx8ab4a8w303x3dsw6jll18bp94yyj0-python3.13-onnxruntime-1.26.0/lib/python3.13/site-packages/onnxruntime/capi/libonnxruntime_providers_cuda.so [...] undefined symbol: nvrtcGetProgramLogSize 

this is fixed by #536479, which is in nixos-unstable right now. i replicated the issue locally on your revision then confirmed on the latest revision that it was fixed. updating your flake/channel inputs should resolve this :)
