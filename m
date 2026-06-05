From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dinish: build from source, use installFonts
Date: Fri, 05 Jun 2026 07:30:10 +0000
Message-ID: <528161.c4629206225@nixpkgs.nixlore.dev>
In-Reply-To: <528161@nixpkgs.nixlore.dev>
References: <528161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528161#issuecomment-4629206225
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh I think I know what this is from, I was hoping nix itself would already handle this for me. 

Fairly certain this is https://github.com/playbeing/dinish/blob/main/tools%2Fupdate-version.sh leaking the date into the build

I'll mess with it in the morning, I probably didn't notice after the first build since nix wouldn't change anything until purposely invalidating the hash again

EDIT: potentially also this is leaveDotGit shenanigans getting me, I will try to patch that script to hardcode the values.
