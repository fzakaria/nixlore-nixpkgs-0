From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: Add splicing utilities
Date: Thu, 30 Oct 2025 18:19:25 +0000
Message-ID: <426889.c3469419300@nixpkgs.nixlore.dev>
In-Reply-To: <426889@nixpkgs.nixlore.dev>
References: <426889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426889#issuecomment-3469419300
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Force pushed to go beyond the formatting errors. I hope to take a look at the [performance report](https://github.com/NixOS/nixpkgs/actions/runs/17527786181?pr=426889).
> 
> EDIT: it looks like it is net neutral (essentially) @roberth.

This would need to be tested on a cross package set to assess eval impact, as all the overhead would be there rather than in a native one.
