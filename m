From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{k3s,rke2}: avoid IFD when generating auto-deploy chart manifests
Date: Fri, 18 Sep 2026 13:35:27 +0000
Message-ID: <561842.r5248323311@nixpkgs.nixlore.dev>
In-Reply-To: <561842@nixpkgs.nixlore.dev>
References: <561842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561842#pullrequestreview-5248323311
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been thinking of doing something like this for a while but never got around to it, thanks! Formatting isn't right according to CI and one suggestion from me, LGTM otherwise.

Also ran the `auto-deploy` test locally with IFD disabled, worked as expected.
