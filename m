From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: add mail-sender options and service
Date: Tue, 17 Nov 2026 13:59:31 +0000
Message-ID: <589462.c6950185764@nixpkgs.nixlore.dev>
In-Reply-To: <589462@nixpkgs.nixlore.dev>
References: <589462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589462#issuecomment-6950185764
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i generally would prefer to use a DynamicUser approach

I concur with this. While the others may not be dynamic, I'm not seeing any reason this can't be. Dynamic should be preferred in my opinion.

> LoadCredential

I'd also prefer to see credentials used. They simplify the permissions story on secrets since they're read by root from their source. If switching to DynamicUser then you'll really want to use credentials.
