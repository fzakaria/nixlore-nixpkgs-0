From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mplayer: enable strictDeps and structuredAttrs, add versionCheckHook
Date: Sat, 30 May 2026 18:54:19 +0000
Message-ID: <526049.c4583899644@nixpkgs.nixlore.dev>
In-Reply-To: <526049@nixpkgs.nixlore.dev>
References: <526049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526049#issuecomment-4583899644
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure / haven't tested if we can replace the `optional` enable/disable flags at the bottom of the `configureFlags` list with `enableFeature` as well.
