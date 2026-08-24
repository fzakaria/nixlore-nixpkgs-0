From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Mon, 24 Aug 2026 13:34:26 +0000
Message-ID: <487367.c5395972537@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#issuecomment-5395972537
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIRC in the past they still used the multi-container setup for a [distributed architecture](https://docs.netbird.io/selfhosted/maintenance/scaling/scaling-your-self-hosted-deployment) (running accross multiple servers) / [high-availability](https://docs.netbird.io/selfhosted/maintenance/scaling/high-availability) (commercial license required). But I think they updated their docs now and also use the combined binary there.

Combined binary or not, I think to the service interface we expose, it doesn't matter. E.g: Users should be able to run multiple relays, without having to run everything else. This can be done with the combined binary or just with `netbird-relay`. 

Agreed that we should adopt it for the module. Although, it might be better to ask netbird for clarification.

I've asked in matrix for a new space, I'll share it once available, otherwise I'll open a Github issue here.
