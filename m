From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s,rke2: clean up manifests via linkFarm on config changes
Date: Mon, 25 May 2026 19:46:43 +0000
Message-ID: <520433.r4358412817@nixpkgs.nixlore.dev>
In-Reply-To: <520433@nixpkgs.nixlore.dev>
References: <520433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520433#pullrequestreview-4358412817
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea, this is a good improvement. It should have been done like this from the beginning tbh. Unfortunately, k3s didn't follow symlinked manifest directories back then.

However, since previous symlinks will remain in the manifest directory, users could end up with conflicting manifest contents. There should be a migration guide on how to remove previous symlinks, e.g. in the release notes.

Please check also formatting
