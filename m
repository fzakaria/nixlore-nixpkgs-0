From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: remove by-name overrides (part 2)
Date: Sun, 25 Jan 2026 19:22:27 +0000
Message-ID: <483689.c3797122506@nixpkgs.nixlore.dev>
In-Reply-To: <483689@nixpkgs.nixlore.dev>
References: <483689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483689#issuecomment-3797122506
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm aware that that objection has been made in the past. (See also #469771, where Aleksanaa noted that others have made that objection, but where no objection was made.)

My opinion is:
* Yeah, it could be taken as a breaking change, that's why I'm not backporting it. :)
* The breaking change (if it even counts as one) is absolutely worth it: at a minimum, it will enable substantial simplification of nixpkgs-vet (NixOS/nixpkgs-vet#181), which will allow us to add support for other by-name directories in a clean and easy manner.
