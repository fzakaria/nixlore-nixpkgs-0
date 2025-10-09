From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-bin: support darwin platforms
Date: Thu, 09 Oct 2025 18:05:18 +0000
Message-ID: <449760.c3386978526@nixpkgs.nixlore.dev>
In-Reply-To: <449760@nixpkgs.nixlore.dev>
References: <449760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449760#issuecomment-3386978526
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The diff makes me feel like splitting a separate darwin.nix for darwin derivations.
> 
> As someone who works on a large number of dual Linux/Darwin packages, I disagree. The darwin changes are a small proportion of the overall file. Splitting them would introduce a maintenance burden requiring duplication between the two derivations.
> 
> Reviewers generally ask for platform-split derivations to be merged. There are 37 packages with a darwin.nix file vs. 3340 packages with darwin changes inline.
> 
> The changes are small and quite readable.

Oh my. This was posted 3 minutes before I pushed my changes with the split... 

Let me know which one is preferred!
