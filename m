From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.torch: cudnn runtime compilation fails - libnvrtc not in runpath
Date: Tue, 16 Dec 2025 23:13:06 +0000
Message-ID: <461334.c3662826704@nixpkgs.nixlore.dev>
In-Reply-To: <461334@nixpkgs.nixlore.dev>
References: <461334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461334#issuecomment-3662826704
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it does not look at the runpath of libtorch_cuda.so nor libcudnn.so - so adding nvrtc to torch's runpath is a no-op and it only would work accidentally.

No, cf. "`RUNPATH from ...`"
