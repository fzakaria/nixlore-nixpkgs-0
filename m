From: "dec05eba" <dec05eba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-screen-recorder: 5.10.2 -> 5.11.2
Date: Sat, 27 Dec 2025 22:04:26 +0000
Message-ID: <474611.c3694253704@nixpkgs.nixlore.dev>
In-Reply-To: <474611@nixpkgs.nixlore.dev>
References: <474611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474611#issuecomment-3694253704
X-GitHub-Login: dec05eba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update added a new optional dependency, libjpeg-turbo for webcam capture with mjpeg option. Should that optional dependency be specified somehow in the nix package? Only the .so file is needed (libturbojpeg.so.0), not the header files.
