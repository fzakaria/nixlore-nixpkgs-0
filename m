From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: 0.0.23 -> 0.0.24
Date: Fri, 15 May 2026 14:14:58 +0000
Message-ID: <520447.r4298749205@nixpkgs.nixlore.dev>
In-Reply-To: <520447@nixpkgs.nixlore.dev>
References: <520447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520447#pullrequestreview-4298749205
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The problem with the version patch is that we will have to be maintaining it as this is not a one time thing, but how they have been doing the versioning for a while. It's a thing with their CI, version bump is triggered after tagged version releases.

I have been looking into this, but forgot to make the PR. We can just run the same version bump script already present in the project.
