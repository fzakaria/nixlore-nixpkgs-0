From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin-lsp: init at 262.4739.0
Date: Thu, 30 Apr 2026 08:39:52 +0000
Message-ID: <514623.c4350959170@nixpkgs.nixlore.dev>
In-Reply-To: <514623@nixpkgs.nixlore.dev>
References: <514623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514623#issuecomment-4350959170
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I am happy for this to merge and I have tested this, but there is some changes I want to make to this package however I will wait until this is merged to do a followup pr.
> 
> What kind of changes are you thinking about ?

Just non-blocking changes like using lib.platforms.darwin instead of defining the darwin machines. Removing the unneeded IMO assertions and making all the inputs required & adding a throw for unsupported platform to archiveHash and archiveFile.
