From: "coral-discord" <coral-discord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fetch distros at build time
Date: Thu, 30 Apr 2026 17:45:13 +0000
Message-ID: <507728.c4354775135@nixpkgs.nixlore.dev>
In-Reply-To: <507728@nixpkgs.nixlore.dev>
References: <507728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507728#issuecomment-4354775135
X-GitHub-Login: coral-discord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey everyone, coral from discord here.

Yes, we are moving to a bootstrap updater flow as the #1 feature request we got from users on Linux has been " **PLEASE MAKE UPDATING AUTOMATIC** ". I realize this breaks some of the NixOS flows but we are going to keep respecting the `SKIP_HOST_UPDATE` flag after we've deployed the updater.

Our goal is to align with how Steam ships updates, as our JS code often depends on new native code. That didn't use to be a problem as we frankly haven't done much on Linux over the past years but that's changing as we've spent effort on improving the Linux client lately. 

You can run the `updater_bootstrap` with `--help` btw, it should tell you what it does.

One thing I take away from this thread is that you all want to be able to give `updater_bootstrap` a pinned version, we'll take this feature request and add to our list.

It's hard for us to keep an eye on all the distros but if you ever find something that seems odd/malicious just email me at coral@discord.com .
