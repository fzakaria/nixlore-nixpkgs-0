From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckstation-unofficial: init at 0.1-9483
Date: Sat, 16 Aug 2025 01:40:41 +0000
Message-ID: <433242.c3193131452@nixpkgs.nixlore.dev>
In-Reply-To: <433242@nixpkgs.nixlore.dev>
References: <433242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433242#issuecomment-3193131452
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wow that causes a huge rebuild on darwin, force pushed to guard it behind a linux host. (didn't work initially because of me changing the `postFixup` phase, my mistake)
