From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: fix obj being copied to output
Date: Fri, 19 Sep 2025 22:08:15 +0000
Message-ID: <444385.c3313984698@nixpkgs.nixlore.dev>
In-Reply-To: <444385@nixpkgs.nixlore.dev>
References: <444385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444385#issuecomment-3313984698
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found https://github.com/godotengine/godot/pull/101641.

Can we try using `redirect_build_objects=False` on 4.5?

In any case, thanks for finding this.
