From: "VarNepvius" <VarNepvius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] oxygenfonts: Include missing Oxygen Sans font files and migrate to installFonts
Date: Thu, 25 Jun 2026 19:14:03 +0000
Message-ID: <512963.c4803337965@nixpkgs.nixlore.dev>
In-Reply-To: <512963@nixpkgs.nixlore.dev>
References: <512963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512963#issuecomment-4803337965
X-GitHub-Login: VarNepvius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient i have now migrated the package to use `installFonts`.

I have also changed the source so that an archive is fetched from [the KDE repo](https://invent.kde.org/unmaintained/oxygen-fonts), as the previous source contained font files, that we actually don't want (unhinted versions, a reduced “web font“ that is not a woff, conflicting versions of Oxygen Sans, …), which complicated the build script.

I have left the commits as i made them, although the initial commit is redundant now and one adds the `buildPhase` while the next removes it again. I thought it was good for reviewers to see the process and reason why i changed the source. Should i squash them?
