From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dino Messenger with no default config (sound off) compared to versions elsewhere.
Date: Sat, 13 Dec 2025 19:45:03 +0000
Message-ID: <469614.c3649746680@nixpkgs.nixlore.dev>
In-Reply-To: <469614@nixpkgs.nixlore.dev>
References: <469614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469614#issuecomment-3649746680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fact the package was added without understanding what any of these packages do puts into question why was the choice made of altering defaults **at all** and pushing them to NixOS 25.11

Firstly, let me explain you some details of the NixOS release process: Anything that is currently in master and will land before the branch of to 26.05 in master, will be in 26.05. There is no separate process to pick single packages or modules or changes to a release version. Sometimes and rarely some things are reverted right before a release or in a release because they are not stable enough, yet, but that is usually not for single packages and only is regarding core NixOS functionality. 

So the change done here 8 months ago https://github.com/NixOS/nixpkgs/commit/acac22aafcfba3a891f7a5d24e50bd207f498b22 will automatically land in the next release aka 25.11.

Originally the video codec plugins where added here https://github.com/NixOS/nixpkgs/pull/215211 2,5 years ago.

The defaults of meson options are usually really not that deep. Sometimes things are disabled by default because extra dependencies would be required or auto-detection does not properly work. It is not uncommon for us to enable extra features.

> Can we all agree there needs to be better quality control on the NixOS side about this or at the very least not alter defaults without a reasonable cause ?

NixOS is an open source project run by the community. If you encounter quality bugs, the best way to increase quality is to figure the problem out and open a PR to fix it. You can also review pull requests or just be active in the matrix channel and help people with problems.
