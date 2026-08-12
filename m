From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dosbox-x: 2026.07.02 -> 2026.08.02
Date: Wed, 12 Aug 2026 10:08:29 +0000
Message-ID: <550298.c5265294283@nixpkgs.nixlore.dev>
In-Reply-To: <550298@nixpkgs.nixlore.dev>
References: <550298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550298#issuecomment-5265294283
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
hardware.cpp: In function 'void CAPTURE_AddImage(Bitu, Bitu, Bitu, Bitu, Bitu, float, uint8_t*, uint8_t*)':
hardware.cpp:1292:47: error: 'const AVCodec' {aka 'const struct AVCodec'} has no member named 'sample_fmts'
 1292 |                         if (ffmpeg_aud_codec->sample_fmts != NULL)
      |                                               ^~~~~~~~~~~
hardware.cpp:1293:81: error: 'const AVCodec' {aka 'const struct AVCodec'} has no member named 'sample_fmts'
 1293 |                                 ffmpeg_aud_ctx->sample_fmt = (ffmpeg_aud_codec->sample_fmts)[0];
      |                                                                                 ^~~~~~~~~~~
```

https://github.com/joncampbell123/dosbox-x/issues/6446

Could pin FFmpeg version, but it seems like they're working on verifying a fix. Will draft for now.
