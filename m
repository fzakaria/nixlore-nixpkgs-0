From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: fix cmake include path
Date: Sat, 19 Jul 2025 15:48:59 +0000
Message-ID: <426650.c3092421058@nixpkgs.nixlore.dev>
In-Reply-To: <426650@nixpkgs.nixlore.dev>
References: <426650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426650#issuecomment-3092421058
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `fetchpatch` should only be used for accepted changes as per https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches:
>
> > When adding patches in this manner you should be reasonably sure that the used URL is stable. Patches referencing open pull requests will change when the PR is updated and code forges (such as GitHub) usually garbage collect commits that are no longer reachable due to rebases/amends.

Good to know!

Should we use <https://github.com/AOMediaCodec/libavif/commit/fa01e51605fbb3c86feb7c2ad71df5813f694c87.patch> instead or vendor the patch?
