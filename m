From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vmTools: refresh distribution images
Date: Wed, 21 Oct 2026 18:30:59 +0000
Message-ID: <571542.r5604401331@nixpkgs.nixlore.dev>
In-Reply-To: <571542@nixpkgs.nixlore.dev>
References: <571542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571542#pullrequestreview-5604401331
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

all `vmTools.diskImages` builds reproduce on my machine.

> Oracle Linux's repositories are rolling, with no versioned URLs for appstream. The OL9 hashes had gone stale and failed to fetch; they are refreshed here and will need refreshing again. I'm very open to dropping this one.

i'm fine either way. `tests.vmTools` has been (still is) very broken, to the point that i can't actually regression-test most of these vm-tools PRs: making these more stable/reliable is IMO a great direction to push. that the images were broken and (AFAICT) not reported until now suggests nobody else is relying on them being here.

Reviewed-by: uninsane <uninsane@users.noreply.github.com>
