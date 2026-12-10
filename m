From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-firestore: 2.34.1 -> 2.34.2
Date: Thu, 10 Dec 2026 22:06:27 +0000
Message-ID: <599572.c7602048313@nixpkgs.nixlore.dev>
In-Reply-To: <599572@nixpkgs.nixlore.dev>
References: <599572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599572#issuecomment-7602048313
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Failing on hydra

@RossSmyth Not every run of Hydra succeeds and that doesn't mean specific packages are broken. The builds in a run  can be marked as failed for any number of reasons including OOM, restarted due to updates coming in, a wedged build machine and/or timeouts (usually due to extremely high load averages), etc.

I checked the Darwin list: 
`jupysql`: [fine](https://hydra.nixos.org/build/356919691), `zensical`: newly broken in the metadata check phase, but can't repro locally, possibly a transient error; [posthog]: same issue as `zensical`; `jupysql` [builds](https://hydra.nixos.org/build/356919691)
