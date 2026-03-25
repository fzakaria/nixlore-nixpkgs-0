From: "cmspam" <cmspam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6.6's Spectacle OCR not working despite tesseract being installed.
Date: Wed, 25 Mar 2026 12:04:00 +0000
Message-ID: <491913.c4126046410@nixpkgs.nixlore.dev>
In-Reply-To: <491913@nixpkgs.nixlore.dev>
References: <491913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491913#issuecomment-4126046410
X-GitHub-Login: cmspam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it just me or did this stop working at some point?
I have my languages enabled for the override in environment.systemPackages:

```
    (kdePackages.spectacle.override {
      tesseractLanguages = [
        "eng"
        "jpn"
        "jpn_vert"
        "mon"
      ];
    })
```

This used to work. But at some point it seems to no longer work... at least in my case, spectacle doesn't recognize the tesseract languages being available.
