From: "cubezucker" <cubezucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tandoor-recipes: django password authentication failed
Date: Fri, 16 Jan 2026 09:20:51 +0000
Message-ID: <478444.c3758931205@nixpkgs.nixlore.dev>
In-Reply-To: <478444@nixpkgs.nixlore.dev>
References: <478444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478444#issuecomment-3758931205
X-GitHub-Login: cubezucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well yes. That's absolutely my fault here. Somehow I changed `system.stateVersion` as well and not only the channels. I don't know why, but I learned my lesson today. Thanks for the hint.
