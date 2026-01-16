From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tandoor-recipes: django password authentication failed
Date: Fri, 16 Jan 2026 08:44:19 +0000
Message-ID: <478444.c3758798056@nixpkgs.nixlore.dev>
In-Reply-To: <478444@nixpkgs.nixlore.dev>
References: <478444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478444#issuecomment-3758798056
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shouldn't `stateVersion` prevent the database upgrade in the first place? The tandoor module has no influence on the version of postgres used.
