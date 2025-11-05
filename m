From: "gradientvera" <gradientvera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: old notification config files aren't removed
Date: Wed, 05 Nov 2025 16:25:22 +0000
Message-ID: <458206.c3492154613@nixpkgs.nixlore.dev>
In-Reply-To: <458206@nixpkgs.nixlore.dev>
References: <458206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458206#issuecomment-3492154613
X-GitHub-Login: gradientvera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TornaxO7 Is there any reason why the module uses tmpfiles for these files rather than `environment.etc`? The latter seems like the intended way to do config files like these
