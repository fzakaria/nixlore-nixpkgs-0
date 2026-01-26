From: "micash545" <micash545@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich: add rocm support for machine-learning
Date: Mon, 26 Jan 2026 20:18:49 +0000
Message-ID: <484093.c3801575287@nixpkgs.nixlore.dev>
In-Reply-To: <484093@nixpkgs.nixlore.dev>
References: <484093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484093#issuecomment-3801575287
X-GitHub-Login: micash545
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't. The nix package is probably missing dependencies. I've dug through sources and in nix I don't see onnxruntime_rocm which is used in official docker image.
