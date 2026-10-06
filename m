From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: mark unsupported interpreter with `meta.problems.unsupportedPython`
Date: Tue, 06 Oct 2026 11:01:58 +0000
Message-ID: <540720.c6014834520@nixpkgs.nixlore.dev>
In-Reply-To: <540720@nixpkgs.nixlore.dev>
References: <540720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540720#issuecomment-6014834520
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Thank you for pointing to the specific file.

[nixpkgs-basic-release-checks.nix](https://github.com/NixOS/nixpkgs/blob/9ade44f1d4374fd41d0f442823732cea895d0f4b/pkgs/top-level/nixpkgs-basic-release-checks.nix) explicitly empties the `problems.matchers` Nixpkgs configuration and thus exposes `numpy_1`.
