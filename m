From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: make package more configurable
Date: Sun, 23 Aug 2026 02:27:04 +0000
Message-ID: <553430.c5383795286@nixpkgs.nixlore.dev>
In-Reply-To: <553430@nixpkgs.nixlore.dev>
References: <553430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553430#issuecomment-5383795286
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the policy for NixOS should necessarily be the policy for Nixpkgs. People use built-for-linux packages in Nixpkgs for many other purposes besides NixOS.

I mean in an ideal world, pipewire is just communicating with systemd over D-Bus or Varlink or whatever, right? In that case, whether or not you intend to use it with Systemd isn't even relevant at compile time! *This* is the world we should be striving for.
