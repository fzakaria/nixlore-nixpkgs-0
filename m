From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Sat, 20 Dec 2025 19:04:26 +0000
Message-ID: <471079.r3601224329@nixpkgs.nixlore.dev>
In-Reply-To: <471079@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#pullrequestreview-3601224329
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think we can tweak this so there's no need to invoke `ark --install` or manually update the `kernel.json` file. Here are a few changes that help move this in that direction.

I'm not using jupyter much these days so if this doesn't work with your everyday use we can adjust.
