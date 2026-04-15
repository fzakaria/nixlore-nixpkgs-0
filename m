From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ente: migrate test from minio to garage, minor fixes
Date: Wed, 15 Apr 2026 21:33:53 +0000
Message-ID: <509708.c4255671871@nixpkgs.nixlore.dev>
In-Reply-To: <509708@nixpkgs.nixlore.dev>
References: <509708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509708#issuecomment-4255671871
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would just keep it at something along the lines of "you need an S3 compatible object storage. You can self host that with software like Garage (here is a link with instructions on how to set that up).

And then put the garage specifics into https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/garage.md or the like.

And then continue with now you've got a hostname, bucket name, access key and secret key. Put them into these places.

That way it's also easy to follow when you don't want to use garage because you make the split exactly where both of those services meet in a standardized way.
