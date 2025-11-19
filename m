From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: soundsource: hash mismatch in fixed-output derivation
Date: Wed, 19 Nov 2025 22:03:12 +0000
Message-ID: <463091.c3554805260@nixpkgs.nixlore.dev>
In-Reply-To: <463091@nixpkgs.nixlore.dev>
References: <463091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463091#issuecomment-3554805260
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no snapshot on the `20251025135445` now:
https://web.archive.org/web/*/https://cdn.rogueamoeba.com/soundsource/download/SoundSource.zip
Assuming it was there during previous update, archive.org may have deleted it and now falls back to `20251003134745`, from curl:
```
GET /web/20251025135445/https://cdn.rogueamoeba.com/soundsource/download/SoundSource.zip HTTP/2
HTTP/2 302
x-archive-redirect-reason: found capture at 20251003134745
location: https://web.archive.org/web/20251003134745/https://cdn.rogueamoeba.com/soundsource/download/SoundSource.zip
```
which may be the same .zip file, but somehow different in metadata or something else.
