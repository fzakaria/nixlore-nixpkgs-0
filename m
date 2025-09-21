From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS AMIs: send whole host public keys
Date: Sun, 21 Sep 2025 18:27:37 +0000
Message-ID: <442408.c3316173884@nixpkgs.nixlore.dev>
In-Reply-To: <442408@nixpkgs.nixlore.dev>
References: <442408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442408#issuecomment-3316173884
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would this make the functionality in https://github.com/NixOS/nixpkgs/pull/444040#issuecomment-3308153529 obsolete?   Our AMI has some obscure feature to pre-provision the host-key through user-data which I really want to remove (As it's a terrible idea security wise).
