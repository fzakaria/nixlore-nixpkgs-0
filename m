From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: failure to copy the boot kernel image in the boot partition is not detected
Date: Tue, 05 May 2026 07:45:59 +0000
Message-ID: <500035.c4377408069@nixpkgs.nixlore.dev>
In-Reply-To: <500035@nixpkgs.nixlore.dev>
References: <500035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500035#issuecomment-4377408069
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't mean to imply you haven't experienced an issue; indeed I suspect there's some chance the directory listing thing I mentioned may be it. My concern was with the proposed solution, which I think would slow things down and cause unhelpful maintenance churn. And if the directory listing issue isn't the cause, I also didn't mean to imply it was *definitely* disk corruption; I only meant we lack the evidence to come to any more useful of a conclusion. With no other clues as to where the issue lies, and no way to reproduce it, there's just nothing actionable here, aside from figuring out if the directory listing hypothesis can cause this behavior.
