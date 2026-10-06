From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudPackages: add assistant
Date: Tue, 06 Oct 2026 16:24:40 +0000
Message-ID: <568349.c6020671917@nixpkgs.nixlore.dev>
In-Reply-To: <568349@nixpkgs.nixlore.dev>
References: <568349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568349#issuecomment-6020671917
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know how test the recognize part

To clarify, no need to test those. These are just examples of apps where adding the app to the list isn't enough, but we had to apply more massaging to the package to get it to work properly on NixOS and I was wondering if this is another candidate.

> I need to add this systemd service

Is this used for something else in Nextcloud?

If it's specific to this app, we should handle it like we do for notify_push, i.e. put it into a custom module. Otherwise we could gate it behind a flag in the nextcloud module, or move it into a different module, not sure yet. cc @provokateurin thoughts?
