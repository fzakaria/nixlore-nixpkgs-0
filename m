From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archisteamfarm: 6.3.6.0 -> 6.3.6.1
Date: Mon, 06 Jul 2026 04:27:10 +0000
Message-ID: <534899.c4889076208@nixpkgs.nixlore.dev>
In-Reply-To: <534899@nixpkgs.nixlore.dev>
References: <534899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534899#issuecomment-4889076208
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was there a specific reason that the `src` attribute was switched from using `rev` to using `tag`? I see that value the value is used in the `meta.changelog` definition, but since it's equivalent to `version`, it could just use that value instead. My understanding is that using `tag` with fetchGit and its variants is deprecated, and `rev` is generally preferred, so I wanted to check why it was chosen to be used here.
