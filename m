From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docker_29: init at 29.1.2
Date: Sat, 06 Dec 2025 02:20:19 +0000
Message-ID: <468198.c3619300156@nixpkgs.nixlore.dev>
In-Reply-To: <468198@nixpkgs.nixlore.dev>
References: <468198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468198#issuecomment-3619300156
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we could if the default version is EOL, just not dropping the docker_28 package.

Ah, didn't realize 28 was EOL already. I agree with your approach (initialize `docker_29`, retarget `docker` to point to `docker_29`, don't touch `docker_28` in this PR) then.
