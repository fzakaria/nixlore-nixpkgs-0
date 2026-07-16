From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sable-unwrapped: init at 1.19.4
Date: Thu, 16 Jul 2026 23:36:32 +0000
Message-ID: <510892.r4718334944@nixpkgs.nixlore.dev>
In-Reply-To: <510892@nixpkgs.nixlore.dev>
References: <510892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510892#pullrequestreview-4718334944
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One small issue I stumbled into is that assets are stored both brotli-compressed and uncompressed. Cinny is only stored in uncompressed form and that seems the most sensible to me too.

It's only a few dozen MiB, so not really a big issue.
