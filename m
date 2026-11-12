From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] portable generation of configuration files
Date: Thu, 12 Nov 2026 20:31:52 +0000
Message-ID: <577887.rc4555975470@nixpkgs.nixlore.dev>
In-Reply-To: <577887.rc4551025666@nixpkgs.nixlore.dev>
References: <577887@nixpkgs.nixlore.dev> <577887.rc4551025666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577887#discussion_r4555975470
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/generated-files.nix b/pkgs/pkgs-lib/generated-files.nix

i made a [branch](https://github.com/KiaraGrouwstra/nixpkgs/compare/NixOS%3Anixpkgs%3Amaster...module-conf-gen-format-text) to try this out. turns out that if `pkgs.formats` gained a `generateText`, we can just expose both by `pkgs.generateFiles`' `text`/`source`, like wrappers' `content`/`path`.
