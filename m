From: "misumisumi" <misumisumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 1.0.61 -> 1.0.73
Date: Wed, 22 Jul 2026 16:19:44 +0000
Message-ID: <534884.c5048646151@nixpkgs.nixlore.dev>
In-Reply-To: <534884@nixpkgs.nixlore.dev>
References: <534884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534884#issuecomment-5048646151
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@me-and 

Resolved conflicts caused by the merge of #543950.  
As part of this, support for x86_64-darwin has been removed.  
Also, regarding dependencies, update.sh has been updated to use only the packages required by this script, as noted in the comments.
Version 1.0.73 introduced additional GUI dependencies, which caused a build error. So I added several files to `autoPatchelfIgnoreMissingDeps`.
