From: "sarunint" <sarunint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: winboat
Date: Tue, 18 Nov 2025 14:54:24 +0000
Message-ID: <462513.c3547990623@nixpkgs.nixlore.dev>
In-Reply-To: <462513@nixpkgs.nixlore.dev>
References: <462513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462513#issuecomment-3547990623
X-GitHub-Login: sarunint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've bisected Nixpkgs and found that https://github.com/NixOS/nixpkgs/commit/0729c944866a9e95ec78aeef68a5e4641a4e1a26 is the first commit to make building WinBoat failed. I'm currently too busy to look into it right now, I'll check it out after I'm done with work.
