From: "ethnt" <ethnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracearr: init at 2.5.1
Date: Wed, 04 Feb 2026 23:35:01 +0000
Message-ID: <486972.c3850270812@nixpkgs.nixlore.dev>
In-Reply-To: <486972@nixpkgs.nixlore.dev>
References: <486972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486972#issuecomment-3850270812
X-GitHub-Login: ethnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth I've made some further changes, including using `buildNpmPackage` instead of `stdenv.mkDerivation`. However, I'm not able to get it to work with `npmInstallHook`/`makeWrapperArgs`, it seems to hang at the `npm prune` section of the script.
