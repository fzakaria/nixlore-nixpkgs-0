From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: remove IFD
Date: Sun, 17 May 2026 11:55:57 +0000
Message-ID: <521022.c4470549165@nixpkgs.nixlore.dev>
In-Reply-To: <521022@nixpkgs.nixlore.dev>
References: <521022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521022#issuecomment-4470549165
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Imo the change is not breaking. It repairs something that was broken on read-only /etc and impermanent systems, and is the *correct* thing to do. We are currently in breaking changes freeze, if it were breaking we couldn't merge it, and i'll go ask a release manager about it - but i don't think this should cause issues.
