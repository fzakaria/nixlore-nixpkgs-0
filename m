From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maven: add fixed point evaluation to buildMavenPackage
Date: Wed, 29 Apr 2026 20:58:26 +0000
Message-ID: <513696.r4200670838@nixpkgs.nixlore.dev>
In-Reply-To: <513696@nixpkgs.nixlore.dev>
References: <513696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513696#pullrequestreview-4200670838
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Okay, so this helps eliminate uses of `rec` with `buildMavenPackage`, correct?

If so, this looks good to me.  It's been a while since I did anything with `buildMavenPackage` but I have played around with it in the distant past, FWIW.  :)

Reviewed-by: jerith666 <jerith666@users.noreply.github.com>
