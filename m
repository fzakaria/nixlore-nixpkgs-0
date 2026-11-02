From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spflashtool: init at x.2228
Date: Mon, 02 Nov 2026 14:06:34 +0000
Message-ID: <575466.c6579175917@nixpkgs.nixlore.dev>
In-Reply-To: <575466@nixpkgs.nixlore.dev>
References: <575466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575466#issuecomment-6579175917
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is also https://github.com/shomykohai/penumbra which is much less cursed

agree (i also use mtkclient), it's a very good utility

Due to
1. partially closed source
2. unofficial mirror (idk if it's even legal to package this tool)
3. Qt4 stack in 5th version (qt4 removed from nixpkgs)
4. broken userspace in 5th version (unless ioctl error handling is replaced to null)
5. broken theming
6. no longer maintained by mediatek 

I'm not sure is it even reasonable to package this toolset, arguing only for "penumbra has small inconsistency compared to classic flashtools"
