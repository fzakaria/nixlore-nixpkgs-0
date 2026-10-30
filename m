From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkProtonBinDerivation: init
Date: Fri, 30 Oct 2026 05:24:29 +0000
Message-ID: <580401.c6515678652@nixpkgs.nixlore.dev>
In-Reply-To: <580401@nixpkgs.nixlore.dev>
References: <580401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580401#issuecomment-6515678652
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It may be out of scope/not something to have built into the helper, but a way to patch/replace files in the extracted tree could be useful, not sure how it would be done, given everything is symlinked currently.

I think this kinda goes hand in hand with the module keenan suggested. I think its definitely out of scope for this PR, but in the future we can definitely look at modifying the helper to expose files we want to be able to actually modify
