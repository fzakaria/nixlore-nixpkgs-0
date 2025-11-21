From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cuda-modules: avoid unnecessary re-evaluations
Date: Fri, 21 Nov 2025 03:03:56 +0000
Message-ID: <462761.rc2548387042@nixpkgs.nixlore.dev>
In-Reply-To: <462761.rc2543362716@nixpkgs.nixlore.dev>
References: <462761@nixpkgs.nixlore.dev> <462761.rc2543362716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462761#discussion_r2548387042
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/backendStdenv/default.nix b/pkgs/development/cuda-modules/backendStdenv/default.nix

The `override` bit indeed frustrating, especially given that `stdenvAdapters` tend to use it
