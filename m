From: "SemMulder" <SemMulder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: actual-server 25.12.0: service fails to start
Date: Thu, 01 Jan 2026 14:51:48 +0000
Message-ID: <475898.c3703792787@nixpkgs.nixlore.dev>
In-Reply-To: <475898@nixpkgs.nixlore.dev>
References: <475898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475898#issuecomment-3703792787
X-GitHub-Login: SemMulder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it might be required to override `nodejs` within `yarn-berry` here: https://github.com/NixOS/nixpkgs/blob/1c4d72de11c5053c5d7058bfcea366ee050ab752/pkgs/by-name/ac/actual-server/package.nix#L14
