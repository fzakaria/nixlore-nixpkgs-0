From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cdemu: migrate to by-name and refactor definitions
Date: Tue, 04 Nov 2025 21:07:09 +0000
Message-ID: <458540.r3418622117@nixpkgs.nixlore.dev>
In-Reply-To: <458540@nixpkgs.nixlore.dev>
References: <458540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458540#pullrequestreview-3418622117
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TBH I'm not sure how I feel about scattering these packages into different folders. I don't think anything re-uses any of them and they are usually released together. So if nothing else, splitting these up will make checking the update status slightly more incovenient.

But all of that might just be me, being sentimental, because cdemu was my first contribution to nixos. So I'll agree and approve.

I'll not review all of it immediately, because I'm currently mobile. Splitting modifications and moves into separate commits would make this somewhat more easy.
