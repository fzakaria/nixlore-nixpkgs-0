From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maven: add fixed point evaluation to buildMavenPackage
Date: Thu, 30 Apr 2026 12:12:08 +0000
Message-ID: <513696.c4352334217@nixpkgs.nixlore.dev>
In-Reply-To: <513696@nixpkgs.nixlore.dev>
References: <513696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513696#issuecomment-4352334217
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jerith666 

> Okay, so this helps eliminate uses of rec with buildMavenPackage, correct?

Yes, when this is merged, `buildMavenPackage` supports being called with a function that provides access to `finalAttrs`.

I'll update the description to better reflect this.
