From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hayase: init at 6.4.38
Date: Sat, 29 Nov 2025 00:16:41 +0000
Message-ID: <465960.c3590734080@nixpkgs.nixlore.dev>
In-Reply-To: <465960@nixpkgs.nixlore.dev>
References: <465960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465960#issuecomment-3590734080
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I could try building it from source and changing this to hayase-bin maybe. Thoughts?

I'd definitely feel more comfortable with it if it was built from source, but...

> If I'm not mistaken [this](https://github.com/hayase-app/electron) is the source code. The build process is not transparent but again not uncommon for binary packages.

That repo links to a private submodule:
https://github.com/hayase-app/electron/blob/75345befce3f6cafc32510ada34a6a93fc457b63/.gitmodules#L1-L3

...and then uses a binary electron executable from it:
https://github.com/hayase-app/electron/blob/75345befce3f6cafc32510ada34a6a93fc457b63/electron.vite.config.ts#L10-L69

I'm not familiar with electron, but I doubt that's normal.
