From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: install shell integration templates
Date: Thu, 15 Oct 2026 06:27:36 +0000
Message-ID: <574115.c6185955892@nixpkgs.nixlore.dev>
In-Reply-To: <574115@nixpkgs.nixlore.dev>
References: <574115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574115#issuecomment-6185955892
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fine with including this, but are you sure this does what you want? If you expose these files in one derivation, and then wrap starship so that it has a different path, won't the files still call the old starship? I may be misunderstanding the home-manager changes, so please do let me know what exactly is the plan with this.
