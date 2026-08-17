From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: make package more configurable
Date: Mon, 17 Aug 2026 11:11:44 +0000
Message-ID: <553430.c5315276885@nixpkgs.nixlore.dev>
In-Reply-To: <553430@nixpkgs.nixlore.dev>
References: <553430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553430#issuecomment-5315276885
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `systemdLibs` commit probably helps everyone. A very thin cut in the dependency block.

@aanderse, I'm curious about what hit you. Trying to use Nixpkgs' full pipewire in Alpine/Void random container? Or some smaller package that depends on pipewire?
