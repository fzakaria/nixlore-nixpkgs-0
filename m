From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: mark package as insecure
Date: Tue, 17 Feb 2026 14:13:46 +0000
Message-ID: <491337.c3914927034@nixpkgs.nixlore.dev>
In-Reply-To: <491337@nixpkgs.nixlore.dev>
References: <491337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491337#issuecomment-3914927034
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about it, it might make sense to have a slightly better (a bit more elaborate, or some link to some place where alternatives are mentioned (thinking about [this comment](https://github.com/NixOS/nixpkgs/issues/490996#issuecomment-3908657507))) message and then backport this to 25.11.
That way stable users also get a headsup it's unmaintained and will be dropped. But not so sure about the customs in that regard.
My gut feeling for removal on unstable would then be like 4 weeks from now. Surely not a long time but 26.05 also isn't far away.
