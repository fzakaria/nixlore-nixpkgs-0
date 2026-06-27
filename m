From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcl.tclRequiresCheckHook: refer to tclsh by absolute path
Date: Sat, 27 Jun 2026 05:40:47 +0000
Message-ID: <527901.r4584287010@nixpkgs.nixlore.dev>
In-Reply-To: <527901@nixpkgs.nixlore.dev>
References: <527901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527901#pullrequestreview-4584287010
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea but how does that interact with multiple versions of tclsh? Maybe we should use one from path if exists and if not, fall back to the pinned version? But I really have no idea about tcl so that could also be a none issue.
