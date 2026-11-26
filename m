From: "adrlau" <adrlau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stable-diffusion-cpp: master-1104-5dcfa79 -> 1141-e637c7b, make updater drop master- prefix in tag
Date: Thu, 26 Nov 2026 23:57:54 +0000
Message-ID: <593893.c7206039969@nixpkgs.nixlore.dev>
In-Reply-To: <593893@nixpkgs.nixlore.dev>
References: <593893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593893#issuecomment-7206039969
X-GitHub-Login: adrlau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was also considering this based on what I saw on the other PR where you were active. But shouldn't we also strip the git commit ref part at the end?

A really tiny nit but shouldn't bump and master prefix change be 2 different commits?

Another question was if you know how ryantm handles this? Would be nice to keep the automated bump PRs flowing.
