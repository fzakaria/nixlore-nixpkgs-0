From: "Eliot00" <Eliot00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goldfish: init at 18.11.51
Date: Thu, 22 Oct 2026 11:39:40 +0000
Message-ID: <576213.rc4347856539@nixpkgs.nixlore.dev>
In-Reply-To: <576213.rc4345492980@nixpkgs.nixlore.dev>
References: <576213@nixpkgs.nixlore.dev> <576213.rc4345492980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576213#discussion_r4347856539
X-GitHub-Login: Eliot00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tb/tbox/package.nix b/pkgs/by-name/tb/tbox/package.nix

Thanks! Not yet — I checked upstream, and the fallback is still there (latest release is v1.8.2). I've filed it upstream now: tboox/tbox#326, and will open the PR against `dev` once the maintainer confirms the approach.
