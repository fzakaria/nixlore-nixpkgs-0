From: "hekazu" <hekazu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] archon-lite: init at 9.3.85
Date: Thu, 25 Jun 2026 10:52:21 +0000
Message-ID: <534358.c4798456467@nixpkgs.nixlore.dev>
In-Reply-To: <534358@nixpkgs.nixlore.dev>
References: <534358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534358#issuecomment-4798456467
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda As mentioned, getting this on stable would be good given there exists at least one user on the nixos-26.05 channel who depends on the FFLogs uploader getting deprecated in favour of this app.

Should any other committer happen by, the nixpkgs-vet failure is due to `appimageTools.wrapType2` not passing along `__structuredAttrs` or `strictDeps` values, so they are not seen on the top level. As this is a build tool failure rather than fault of the package, this was elected to be bypassed in the merge to unstable. See https://github.com/NixOS/nixpkgs/pull/534071#discussion_r3449471053
