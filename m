From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.psycopg: 3.2.11 -> 3.2.12
Date: Fri, 31 Oct 2025 23:27:36 +0000
Message-ID: <455716.c3475220397@nixpkgs.nixlore.dev>
In-Reply-To: <455716@nixpkgs.nixlore.dev>
References: <455716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455716#issuecomment-3475220397
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt The *psycopg* tests [seem to be a bit flakey](https://hydra.cloud.bsocat.net/build/516433#tabs-buildsteps) (success after one retry, but hydra sadly didn't keep the logs of the failure, I think), not sure if this is related to the update or something else. It doesn't really break anything (for me), so this is just an FYI.
