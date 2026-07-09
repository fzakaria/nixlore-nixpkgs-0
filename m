From: "NelsonVides" <NelsonVides@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] immich: 2.7.5 -> 3.0.1
Date: Thu, 09 Jul 2026 13:57:58 +0000
Message-ID: <539560.c4925795437@nixpkgs.nixlore.dev>
In-Reply-To: <539560@nixpkgs.nixlore.dev>
References: <539560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539560#issuecomment-4925795437
X-GitHub-Login: NelsonVides
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I more or less did the CONTRIBUTING steps right, hopefully didn't miss anything 😄

About the release having breaking changes, the concern is first of all that mobile releases keep rolling and might break, though it's nice to hear some reports it still works. The original PR mentioned the possibility to backport, which didn't happen so I just ran it. The official release says that [It's worth mentioning that many of the breaking changes are updates to API endpoints and affect only third-party tools that integrate with Immich's API.](https://github.com/immich-app/immich/discussions/29439) so I'd guess it depends if there's any such integration that could possibly break here 🤷🏽‍♂️
