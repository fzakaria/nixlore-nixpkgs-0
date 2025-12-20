From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proton-ge-bin: not being added to Steam when used with programs.steam.extraCompatPackages
Date: Sat, 20 Dec 2025 17:22:34 +0000
Message-ID: <472746.c3677974208@nixpkgs.nixlore.dev>
In-Reply-To: <472746@nixpkgs.nixlore.dev>
References: <472746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472746#issuecomment-3677974208
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't manually add `pkgs.steam` in your `environment.systemPackages`, the module will do that for you and I'm pretty sure this is what's causing your issue.
