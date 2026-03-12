From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Thu, 12 Mar 2026 15:23:13 +0000
Message-ID: <496325.c4047642658@nixpkgs.nixlore.dev>
In-Reply-To: <496325@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#issuecomment-4047642658
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing to consider would be adding support for ephemeral runners, similar to [services.github-runners.<name>.ephemeral](https://search.nixos.org/options?channel=unstable&query=services.github-runners.%3Cname%3E.ephemeral&show=services.github-runners.%3Cname%3E.ephemeral) . They use systemd to wipe the runner directory and re-register on start. The forgejo-runner does support ephmeral runners too. But I'd need to do some research to make sure this is actually valuable. It does add time for runner cycling in my experience with the github runner.
