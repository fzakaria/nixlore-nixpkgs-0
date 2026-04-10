From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unittcms: init at 1.0.0-beta.27
Date: Fri, 10 Apr 2026 14:53:48 +0000
Message-ID: <494637.c4224645026@nixpkgs.nixlore.dev>
In-Reply-To: <494637@nixpkgs.nixlore.dev>
References: <494637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494637#issuecomment-4224645026
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Separate packages is fine. If you want to update multiple packages at once, there are the combinators as used in https://github.com/NixOS/nixpkgs/blob/00d75ce73ac01e636ef537e98782f1503e9f9a3a/pkgs/tools/audio/kaldi/default.nix#L86-L89 for example.
