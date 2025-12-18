From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roundcube: extra plugins aren't integrated properly
Date: Thu, 18 Dec 2025 09:14:18 +0000
Message-ID: <468713.c3669255080@nixpkgs.nixlore.dev>
In-Reply-To: <468713@nixpkgs.nixlore.dev>
References: <468713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468713#issuecomment-3669255080
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you share your entire nginx config, please? I suspect that somewhere you're accidentally referencing `pkgs.roundcube` instead (in fact, I have roundcube running with two plugins and not have this problem).
