From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ONNX Runtime does not use patched Abseil
Date: Thu, 04 Jun 2026 04:41:46 +0000
Message-ID: <527402.c4619022202@nixpkgs.nixlore.dev>
In-Reply-To: <527402@nixpkgs.nixlore.dev>
References: <527402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527402#issuecomment-4619022202
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, my bad - the actual error I was getting was due to a bug in CUDA 12.6's NVCC.
The patch just fixes warnings. I'm not sure how much we care about that.

It might be an issue again in the future if they ever add more substantial patches upstream, though.
