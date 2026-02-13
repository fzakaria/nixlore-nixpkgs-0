From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sail: init at 0.5.0
Date: Fri, 13 Feb 2026 21:00:06 +0000
Message-ID: <487889.rc2806068706@nixpkgs.nixlore.dev>
In-Reply-To: <487889.patch.bfb46724c334@nixpkgs.nixlore.dev>
References: <487889@nixpkgs.nixlore.dev> <487889.patch.bfb46724c334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487889#discussion_r2806068706
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sail/package.nix b/pkgs/by-name/sa/sail/package.nix

I think versionCheckHook is preferred nowadays:
https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/versionCheckHook.section.md
