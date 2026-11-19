From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pythonRelaxBuildSystemHook: init
Date: Thu, 19 Nov 2026 17:38:01 +0000
Message-ID: <590048.rc4632663357@nixpkgs.nixlore.dev>
In-Reply-To: <590048.patch.0f73c6fd99f4@nixpkgs.nixlore.dev>
References: <590048@nixpkgs.nixlore.dev> <590048.patch.0f73c6fd99f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590048#discussion_r4632663357
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-relax-build-system-hook.py b/pkgs/development/interpreters/python/hooks/python-relax-build-system-hook.py

tomlkit is fine, I think we should also lean on packaging for parsing (parsing.requirements.Requirement) and normalization (packaging.utils has canonicalize_name iirc)  instead of doing this by hand.
