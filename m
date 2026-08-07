From: "Ink-Sakura" <Ink-Sakura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender: it shows "CUDA nvcc compiler not found. Install CUDA toolkit in default location" when it switches to render mode in viewport.
Date: Fri, 07 Aug 2026 07:54:26 +0000
Message-ID: <549185.c5214137162@nixpkgs.nixlore.dev>
In-Reply-To: <549185@nixpkgs.nixlore.dev>
References: <549185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549185#issuecomment-5214137162
X-GitHub-Login: Ink-Sakura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind, it seems that the default CUDA support for sm61 was removed in NixOS. Just adding it back to cudaCapabilities solves the issue. Thanks anyway! OvO
