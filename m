From: "moonpiedumplings" <moonpiedumplings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: fix #256074
Date: Tue, 28 Jul 2026 06:40:51 +0000
Message-ID: <521713.c5100833004@nixpkgs.nixlore.dev>
In-Reply-To: <521713@nixpkgs.nixlore.dev>
References: <521713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521713#issuecomment-5100833004
X-GitHub-Login: moonpiedumplings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, quarto doesn't work at all due to the version of quarto depending on a newer version of pandoc (>=3.8), whereas the pandoc in nixpkgs is  3.7. 

I am attempting to apply to update this pr with the fix from here: https://github.com/NixOS/nixpkgs/issues/519484#issuecomment-4825420112
