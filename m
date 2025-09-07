From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: fails to build
Date: Sun, 07 Sep 2025 13:34:27 +0000
Message-ID: <440210.c3263782066@nixpkgs.nixlore.dev>
In-Reply-To: <440210@nixpkgs.nixlore.dev>
References: <440210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440210#issuecomment-3263782066
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two options: We force `cudaSupport` for `onnxruntime` off in Firefox, or we add Firefox to the list of  packages built with cudaSupport on hydra.nix-community.org.

cc @SomeoneSerge @ConnorBaker
