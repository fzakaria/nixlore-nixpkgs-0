From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio: support aarch64-darwin
Date: Fri, 04 Dec 2026 14:49:59 +0000
Message-ID: <591713.rc4801362182@nixpkgs.nixlore.dev>
In-Reply-To: <591713.rc4800992147@nixpkgs.nixlore.dev>
References: <591713@nixpkgs.nixlore.dev> <591713.rc4800992147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591713#discussion_r4801362182
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix

It should be fine to keep it as is, as long as someone tests updates on darwin and can be pinged if it breaks on darwin. I'm not sure if separating would be the best approach, we still would have the same result.
