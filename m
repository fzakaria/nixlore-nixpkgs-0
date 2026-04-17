From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdterm: init at 2.0.0
Date: Fri, 17 Apr 2026 15:17:34 +0000
Message-ID: <510930.c4269223508@nixpkgs.nixlore.dev>
In-Reply-To: <510930@nixpkgs.nixlore.dev>
References: <510930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510930#issuecomment-4269223508
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> package looks good, but you're failing CI (nixpkgs-vet) on:
> 
> > Please enable __structuredAttrs = true; in pkgs/by-name/jf/jfr-converter/package.nix.
> > (NPV-166)
> 
> see https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166:)

Thanks! Pushed the fixed commit.
