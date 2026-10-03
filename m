From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: 1.21.1 -> 1.24.0
Date: Sat, 03 Oct 2026 08:34:42 +0000
Message-ID: <562300.c5967229166@nixpkgs.nixlore.dev>
In-Reply-To: <562300@nixpkgs.nixlore.dev>
References: <562300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562300#issuecomment-5967229166
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Will probs require breaking changes to module logic and maybe traefik too
> 
> Please clarify. Does that mean this update is not ready for merge as it will break the existing (unchanged) module? If so, please mark this as a draft.
> 
> Also, a reminder that if this needs module changes, they'll have to be merged by `2026-10-26` per the release schedule.

Ah sorry, looks like github didn't save my edit when I updated this. This note is from an older version, where some EE features became open source (pangolin ssh, etc). The potential changes to the module are optional, and can be a different PR. 

This PR is safe to be merged as is, and can be backported so we don't have to mark 26.05 insecure :)
