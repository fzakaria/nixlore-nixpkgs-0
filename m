From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yt-dlp: 2025.10.22 -> 2025.11.12, add JS runtime
Date: Wed, 12 Nov 2025 12:56:26 +0000
Message-ID: <460892.c3521809679@nixpkgs.nixlore.dev>
In-Reply-To: <460892@nixpkgs.nixlore.dev>
References: <460892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460892#issuecomment-3521809679
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, using npmfetchdeps and npmconfighook manually lets us build the ejs package.

Maybe we can push upstream to provide a nodejs lockfile as well, as they [ask](https://github.com/yt-dlp/ejs#development) for such feedback. @SuperSandro2000 do you want to weigh in there? Or we can somehow use the deno lockfile ourselves.

Also, we might have to [adapt the license](https://github.com/yt-dlp/yt-dlp/issues/15012):
> when the yt-dlp-ejs package is built, it bundles code licensed under ISC and MIT.
