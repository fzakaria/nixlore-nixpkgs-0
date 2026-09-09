From: "Parry-97" <Parry-97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unsloth-desktop: add updateScript, fix runtime gaps; 0.1.804-beta -> 0.1.806-beta
Date: Wed, 09 Sep 2026 15:26:27 +0000
Message-ID: <560589.c5604384316@nixpkgs.nixlore.dev>
In-Reply-To: <560589@nixpkgs.nixlore.dev>
References: <560589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560589#issuecomment-5604384316
X-GitHub-Login: Parry-97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tried both the latest version (0.1.807-beta) and the one in this PR, 0.1.806-beta. Both work.

Great, thanks for info. Are you by any chance, reusing the same runtime environment in `~/.unsloth` folder across both appimage and the package runs ? I fear the venv is not being refreshed on launch and reused if already existing. I will check further in upstream sources as well but I understand there might be differences in the way the app image provisions its environment. Could you back up your `.unsloth` folder and relaunch the PR build to install a fresh clean environment and test the GGUF download ?
