From: "no-ej" <no-ej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: dependencies issue
Date: Fri, 12 Sep 2025 12:02:29 +0000
Message-ID: <442115.c3285017946@nixpkgs.nixlore.dev>
In-Reply-To: <442115@nixpkgs.nixlore.dev>
References: <442115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442115#issuecomment-3285017946
X-GitHub-Login: no-ej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Such as?

The same error:
```
ERROR: Error opening input files: Invalid data found when processing input
[EmbedThumbnail] mutagen: Adding thumbnail to "/home/user/video.mp4"
WARNING: unable to embed using mutagen; not a MP4 file
[EmbedThumbnail] mutagen was not found. Falling back to AtomicParsley
[EmbedThumbnail] atomicparsley: Adding thumbnail to "/home/user/video.mp4"
WARNING: Unable to embed thumbnails using AtomicParsley; AtomicParsley error: bad mpeg4 file (ftyp atom missing or alignment error).
ERROR: 'streams'
```

> I cannot reproduce this locally on unstable.

You didn't even pass the `--embed-thumbnail` option so of course you didn't get the error. Re-open this issue as it's still present
