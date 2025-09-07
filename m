From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.12-rapidocr-onnxruntime
Date: Sun, 07 Sep 2025 20:41:40 +0000
Message-ID: <439898.c3264029380@nixpkgs.nixlore.dev>
In-Reply-To: <439898@nixpkgs.nixlore.dev>
References: <439898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439898#issuecomment-3264029380
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

issue also happens on master 84e2411f0932b02e90dfce8d476fe05c53f4df3e too
with `config = { cudaSupport = true; allowUnfree = true; }` and attribute `python313Packages.rapidocr-onnxruntime`
