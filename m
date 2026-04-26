From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-monochrome-emoji: use installFonts, rootDir
Date: Sun, 26 Apr 2026 23:26:32 +0000
Message-ID: <513776.c4323296976@nixpkgs.nixlore.dev>
In-Reply-To: <513776@nixpkgs.nixlore.dev>
References: <513776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513776#issuecomment-4323296976
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm already seen this kind of pattern in filename, and i'm not sure if there is expected conventions about them, are we really supposed to remove them from the filename?

@Sigmanificient I'm assuming you're referring to this line:

```
rename 's/\[.*\]//' $out/share/fonts/truetype/*
```

If so then I have no idea whether there's a decided-on convention or, if so, what that convention is. I left the `rename` in place just to minimize the number of changes I was making to the existing package.

@pancaek Tagging you in since you seem to have a lot of experience with fonts in nixpkgs: Is the `rename` desirable, or should it be dropped?
