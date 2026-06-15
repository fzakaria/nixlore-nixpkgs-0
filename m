From: "Coda-Coda" <Coda-Coda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] logseq_2: init at 2.0.2
Date: Mon, 15 Jun 2026 00:07:37 +0000
Message-ID: <516682.c4703512489@nixpkgs.nixlore.dev>
In-Reply-To: <516682@nixpkgs.nixlore.dev>
References: <516682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516682#issuecomment-4703512489
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Should I still package the OG version?
> 
> Not at all, since the OG version is in "maintenance" mode, they will keep it alive but no more features, afaik.

Hi @TomaSajt, I would really appreciate if you could please still package the OG version (perhaps separately as `logseq-og`) because the DB version still doesn't yet support two-way sync between DB and markdown (see: https://github.com/logseq/logseq/pull/12593). So there's still a range of use-cases which rely on directly being able to edit markdown that the DB version doesn't support (yet). Also in the long term it would be nice for those who don't want to switch to the DB version to have the option of sticking with the OG version.

I see here (https://github.com/NixOS/nixpkgs/issues/528213#issuecomment-4629240290) that you are:
>  "still working on a way to patch the current version to work with electron 40+"

so it seems like you're already trying to keep the OG version working in nixpkgs perhaps?

(I did try a bit to get LogSeq OG working myself with a non-EOL version of electron, but didn't have success).
