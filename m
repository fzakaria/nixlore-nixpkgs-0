From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $out/share/pixmaps isn't in line with freedesktop specification
Date: Tue, 07 Apr 2026 21:01:14 +0000
Message-ID: <428824.c4202180972@nixpkgs.nixlore.dev>
In-Reply-To: <428824@nixpkgs.nixlore.dev>
References: <428824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428824#issuecomment-4202180972
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "best" solution is probably to have both the full sized and a scaled down below 1024x1024 one as a fallback *if* we decide to patch the hicolor-icon-theme (this has probably been discussed before). Since  nothing has been implemented though, just providing the scaled down version is what we should do for now in my opinion.
