From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jagex-launcher: init at 0.1.8
Date: Fri, 04 Sep 2026 19:57:20 +0000
Message-ID: <547255.rc3937490303@nixpkgs.nixlore.dev>
In-Reply-To: <547255.rc3937488643@nixpkgs.nixlore.dev>
References: <547255@nixpkgs.nixlore.dev> <547255.rc3937488643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547255#discussion_r3937490303
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jagex-launcher/package.nix b/pkgs/by-name/ja/jagex-launcher/package.nix

Maybe we could have a shorter comment here and keep the disabled Auto-Update logic. However it may be better to use wrapProgram to set APPIMAGE_EXTRACT_AND_RUN 1 instead of substituteInPlace?
