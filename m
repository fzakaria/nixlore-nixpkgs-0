From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFrom{GitHub, Codeberg, Gitea}: allow overriding function name
Date: Sat, 07 Feb 2026 06:14:41 +0000
Message-ID: <487838.r3766386612@nixpkgs.nixlore.dev>
In-Reply-To: <487838@nixpkgs.nixlore.dev>
References: <487838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487838#pullrequestreview-3766386612
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for this. I was planning to do it after I added `fetchFromCodeberg` but alas, _i forgor_.

Diff looks good; I don't think there's a better way to do it without using something other than `makeOverridable`.

Reviewed-by: SigmaSquadron <SigmaSquadron@users.noreply.github.com>
