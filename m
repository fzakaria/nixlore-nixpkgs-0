From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chafa: webp format missing
Date: Thu, 15 Oct 2026 16:25:54 +0000
Message-ID: <574058.c6196966015@nixpkgs.nixlore.dev>
In-Reply-To: <574058@nixpkgs.nixlore.dev>
References: <574058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574058#issuecomment-6196966015
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I think it's because some change in the dependency tree of chafa on master caused libwebp to be a indirect dependency of chafa, thus make the webp format work.  So we could backport that change (haven't look into it and see which commit it is though), but a better way would be to directly specify the dependency.
