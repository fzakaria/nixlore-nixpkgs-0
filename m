From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/incus: gate bucket support since it requires insecure minio
Date: Sat, 02 May 2026 12:52:25 +0000
Message-ID: <514811.c4363819202@nixpkgs.nixlore.dev>
In-Reply-To: <514811@nixpkgs.nixlore.dev>
References: <514811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514811#issuecomment-4363819202
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the timing of marking minio insecure and the replacement of minio upstream did not align. Perhaps this way of making the users act in a visible way could have be better, but this PR is better than an even more unclear message that minio is vulnerable and users having to track down where it's getting included and having no way to influence the module.

This option is going to be quickly removed again, now that 7.0 is out, and will be handled in #515853
