From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 144.0.3719.115 -> 145.0.3800.58
Date: Thu, 19 Feb 2026 12:16:23 +0000
Message-ID: <490349.c3926897197@nixpkgs.nixlore.dev>
In-Reply-To: <490349@nixpkgs.nixlore.dev>
References: <490349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490349#issuecomment-3926897197
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @iedame, @adamcstephens, the download link is broken now.
> 
> ```
> $ curl https://packages.microsoft.com/repos/edge/pool/main/m/microsoft-edge-stable/microsoft-edge-stable_145.0.3800.58-1_amd64.deb
> 404: Not Found%
> ```

I noticed during a check of my update script automation that it is no longer detecting the latest release; it's currently only picking up versions up to 144.0.3719.115. I’m not sure yet exactly which upstream change caused it, but I'm looking into it.

Edit: Looks like Microsoft just removed that .deb file, previous releases are still there. MS download page uses the same URL, other distros too. Looking into it.
