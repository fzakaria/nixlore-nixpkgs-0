From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Add option `randomizedOffset`
Date: Sat, 14 Mar 2026 22:05:19 +0000
Message-ID: <478737.c4061510362@nixpkgs.nixlore.dev>
In-Reply-To: <478737@nixpkgs.nixlore.dev>
References: <478737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478737#issuecomment-4061510362
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As previously implied, this does not generally work even when the initial `RandomizedOffset` workload distribution is fine because the `borg create` execution time is not static. For example, my daily `borg create` tracking `$HOME` regularly fluctuates between 5--40 minutes of execution time and takes drastically longer when creating large files.

Now I understand what point you were trying to make. (As feedback: Your previous "I set it up like this and that" just left me with a question mark over my head, wondering why I should care and why you are telling me this.) 

> I am against upstreaming such a fragile option

Fair enough. It's the perfect solution for my usecase, so I'll definitely keep it, though.
