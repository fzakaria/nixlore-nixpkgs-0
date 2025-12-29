From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 4.2.1 -> 4.3.1
Date: Mon, 29 Dec 2025 22:11:56 +0000
Message-ID: <474847.c3697646517@nixpkgs.nixlore.dev>
In-Reply-To: <474847@nixpkgs.nixlore.dev>
References: <474847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474847#issuecomment-3697646517
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update seems to have broken the nixos fish pre-init hook, it looks like fish now ignores changes to `$fish_function_path` at that stage of the shell init.
