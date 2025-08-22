From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mastodon: mastodon-tootctl broken when using sudo-rs
Date: Fri, 22 Aug 2025 12:45:07 +0000
Message-ID: <435839.c3214260441@nixpkgs.nixlore.dev>
In-Reply-To: <435839@nixpkgs.nixlore.dev>
References: <435839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435839#issuecomment-3214260441
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah this entire wrapper shouldn't exist or at least give an error message when being called from the wrong user…

Care to file a PR?
