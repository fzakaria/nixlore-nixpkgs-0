From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ws-butler: avoid `fetchFromSavannah`
Date: Wed, 07 Jan 2026 21:12:26 +0000
Message-ID: <477666.c3720836609@nixpkgs.nixlore.dev>
In-Reply-To: <477666@nixpkgs.nixlore.dev>
References: <477666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477666#issuecomment-3720836609
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we remove fetchFromSavannah altogether? It is not used anymore after this PR (but may be used downstream).

@jian-lin and I met halfway on this and kept `fetchFromSavannah` in-tree in case downstreams would like to use it, the motivation for removing it completely is if it's not usable anymore which may or may not be the case in the future. Currently it is still usable and is being utilized for MELPA generation.
