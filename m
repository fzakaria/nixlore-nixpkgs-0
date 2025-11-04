From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Add option createCommand
Date: Tue, 04 Nov 2025 18:04:58 +0000
Message-ID: <456803.c3487401988@nixpkgs.nixlore.dev>
In-Reply-To: <456803@nixpkgs.nixlore.dev>
References: <456803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456803#issuecomment-3487401988
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I forgot that we read those from files. I think this might need some revising in that case, but it's probably out of scope for this PR.

What you proposed above should be okay for now. Perhaps update the descriptions of exclude and pattern to mention that they are ignored/omitted when using create-tar
