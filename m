From: "ctstk" <ctstk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetuml: crash on startup
Date: Wed, 14 Oct 2026 10:32:55 +0000
Message-ID: <573956.c6166361051@nixpkgs.nixlore.dev>
In-Reply-To: <573956@nixpkgs.nixlore.dev>
References: <573956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573956#issuecomment-6166361051
X-GitHub-Login: ctstk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinning a nixpkgs input to rev b1b875982b17dabde9b4a37f3e229e74913e6db3 did not yield a working jetuml, but pinning to [6f58ee5d7edb6ef5fa2b14188017e7c5f10512ea](https://github.com/NixOS/nixpkgs/commit/6f58ee5d7edb6ef5fa2b14188017e7c5f10512ea) did.

[JetUML updated to Java 25](https://github.com/prmr/JetUML/releases#release-v3.10) while the derivation for JetUML did not. Could this be the issue?
