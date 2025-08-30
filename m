From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Policy/Procedure for additions to knownVulnerabilities with dependents
Date: Sat, 30 Aug 2025 17:38:59 +0000
Message-ID: <438361.c3239421771@nixpkgs.nixlore.dev>
In-Reply-To: <438361@nixpkgs.nixlore.dev>
References: <438361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438361#issuecomment-3239421771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LeSuisse What are your points on people stopping to update because the software they need is no longer available or they can no longer compile it on their hardware? I had this with libsoup_2 and qtwebkit where people reached out to me after 2 weeks not updating and asking when this is going to be fixed and that they cannot update until then. I tried to convince them to comment out the software until it is fixed but that was not granted with success. Furthermore, I am very afraid that we are promoting not updating with those very aggressive approaches.

> Proactively drop soon-to-be-EOL versions: When possible, we should remove versions that will reach EOL before the end of the next stable cycle to minimize the workload for stable users during a cycle.

This works very well when the software is going EOL within a few weeks and sometimes months after the release but very poor when it goes EOL at the very end of the release cycle like two weeks before it ends. Usually ecosystems have not caught up at this point and trying to convince upstream developers and maintainers to jump to the next version of something if they still have 5 months of support is not only stressful but also feels very demanding and creates for everyone a lot of artificial stress where we could just acknowledge those potential two weeks and accept it and have the next version in the next release cycle.
