From: "TouriM" <TouriM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: direnv
Date: Tue, 18 Nov 2025 11:03:30 +0000
Message-ID: <461781.c3546972186@nixpkgs.nixlore.dev>
In-Reply-To: <461781@nixpkgs.nixlore.dev>
References: <461781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461781#issuecomment-3546972186
X-GitHub-Login: TouriM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for a better understanding.
Would be possible to have the shells as options? That way direnv does not force nix to install unnecessary packages. And thus has a smaller error surface. For better backward compatibility all shells could be enabled by default.
