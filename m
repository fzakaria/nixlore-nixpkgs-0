From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_1: fix build after 3.0.19 patch update
Date: Thu, 29 Jan 2026 14:09:58 +0000
Message-ID: <485055.r3722977683@nixpkgs.nixlore.dev>
In-Reply-To: <485055@nixpkgs.nixlore.dev>
References: <485055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485055#pullrequestreview-3722977683
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I just did something similar when backporting openssl fixes to 25.05, but here decided to take a different approach and fully got rid of the top-level patches.

So while this PR is fine and can be merged IMHO, I'd like to suggest that once a patch differs between multiple versions, it needs to be placed in version-specific subdirectories for *all* versions. Bu that is beyond the minimal scope of this PR, thanks for taking action.

Reviewed-by: osnyx <osnyx@users.noreply.github.com>
