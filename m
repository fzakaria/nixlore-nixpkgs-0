From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] digilent: init waveforms and adept
Date: Tue, 17 Nov 2026 17:20:08 +0000
Message-ID: <557780.c6955485528@nixpkgs.nixlore.dev>
In-Reply-To: <557780@nixpkgs.nixlore.dev>
References: <557780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557780#issuecomment-6955485528
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@SuperSandro2000](https://github.com/SuperSandro2000) I switched back to requireFile. [@ShowhyT](https://github.com/ShowhyT) What do you mean with your edit from 3 weeks ago? As far as I know, Digilent has added Cloudflare protection to the download url, which now requires browser features that curl does not provide.
> 
> > UPD: Upstream download updates url: https://files.digilent.com/Software/Adept2%20Runtime/2.30.1/digilent.adept.runtime_2.30.1_amd64.deb
> 
> _Edit: `nixpkgs-review pr 557780` does not result in any errors on my machine except some issue with the build logs being unavailable._ _Edit: This means, that the AUR package should no longer work. Are my assumptions correct?_ _Edit: There seems to be an issue with GitHub CI. If it is something I have to fix, please tell me. However, it does not seem that way._

Yes, your assumptions are correct. The updated Digilent download URL is protected by Cloudflare and returns a 403 challenge response when accessed with curl. I also tried the S3 URL shared on the Digilent forum, but it returns AccessDenied as well.

Could you amend the last commit and force-push the PR branch to trigger a new CI run? Also, you can reopen PR to trigger CI
