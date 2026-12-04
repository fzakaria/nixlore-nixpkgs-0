From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio: support aarch64-darwin
Date: Fri, 04 Dec 2026 14:46:56 +0000
Message-ID: <591713.rc4801324943@nixpkgs.nixlore.dev>
In-Reply-To: <591713.rc4800992147@nixpkgs.nixlore.dev>
References: <591713@nixpkgs.nixlore.dev> <591713.rc4800992147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591713#discussion_r4801324943
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix

we could, theoretically make a seperate obs-darwin package. That way OBS maintenance stays the same, whilst @moeleak and/or yourself can mmaintain that leaf?
