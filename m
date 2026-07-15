From: "IamSmeagol" <IamSmeagol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] papermc: update versions, migrate updateScript to api v3
Date: Wed, 15 Jul 2026 21:41:36 +0000
Message-ID: <541251.c4985535935@nixpkgs.nixlore.dev>
In-Reply-To: <541251@nixpkgs.nixlore.dev>
References: <541251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541251#issuecomment-4985535935
X-GitHub-Login: IamSmeagol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just added the v3 api's url response. I was able to build and it seemed fine. 

I think having it go under latest build info makes sense to reuse the request's response instead of making a new api request. 

I was able to use nixpkgs-review pr, it builds 28 packages for papermcServers.
