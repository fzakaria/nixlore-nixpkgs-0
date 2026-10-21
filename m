From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud{33,34,35}: use symlink to cacerts instead of vendored bundle
Date: Wed, 21 Oct 2026 21:25:21 +0000
Message-ID: <576600.c6326899948@nixpkgs.nixlore.dev>
In-Reply-To: <576600@nixpkgs.nixlore.dev>
References: <576600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576600#issuecomment-6326899948
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 @provokateurin Is there any harm in removing the bundled ca-certs? If I understand correctly our module would make it work anyay. 

I think if would make it easier to check that nextcloud indeed doesn't use any in case of future similar incidents. Maybe we can skip the simylink proposed here as we don't need it.
