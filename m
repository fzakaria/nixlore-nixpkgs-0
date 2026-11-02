From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perry: init at 0.5.1664
Date: Mon, 02 Nov 2026 03:44:18 +0000
Message-ID: <581982.rc4438735958@nixpkgs.nixlore.dev>
In-Reply-To: <581982.patch.9cf7560eb06c@nixpkgs.nixlore.dev>
References: <581982@nixpkgs.nixlore.dev> <581982.patch.9cf7560eb06c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581982#discussion_r4438735958
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perry/package.nix b/pkgs/by-name/pe/perry/package.nix

Since Perry is a compiler, I don’t think checking if it compiles and outputs a version is sufficient. Can you make a simple test to minimally verify that something compiles—ie a hello world kinda test
