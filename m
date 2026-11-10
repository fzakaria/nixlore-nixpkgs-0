From: "redxtech" <redxtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadlock-mod-manager: 1.1.0 -> 2.3.0; deadlock-mod-manager-cef: init
Date: Tue, 10 Nov 2026 02:56:27 +0000
Message-ID: <576813.c6757669330@nixpkgs.nixlore.dev>
In-Reply-To: <576813@nixpkgs.nixlore.dev>
References: <576813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576813#issuecomment-6757669330
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for working on updating this!

i think since you make your fork, some rust platform changes have hit nixpkgs master that prevent this from building once merged.

specifically, you need to add `aws-lc` and `sqlite` to the `buildInputs`, otherwise it fails to build.
