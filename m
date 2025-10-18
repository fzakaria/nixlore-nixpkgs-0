From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix CMake 4.0 builds
Date: Sat, 18 Oct 2025 00:47:40 +0000
Message-ID: <451118.c3417641615@nixpkgs.nixlore.dev>
In-Reply-To: <451118@nixpkgs.nixlore.dev>
References: <451118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451118#issuecomment-3417641615
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pyca/cryptography/compare/42.0.1...42.0.4

Presumably it is https://github.com/pyca/cryptography/pull/10322, as backported in https://github.com/pyca/cryptography/commit/0e0e46f5f73f477b8ee9682738c42129d5d60177. Just disabling the tests seems the way to go.
