From: "Zirconium419122" <Zirconium419122@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfoam: init at 2512
Date: Mon, 22 Jun 2026 20:57:39 +0000
Message-ID: <524003.c4772982330@nixpkgs.nixlore.dev>
In-Reply-To: <524003@nixpkgs.nixlore.dev>
References: <524003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524003#issuecomment-4772982330
X-GitHub-Login: Zirconium419122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> --> FOAM FATAL ERROR: (openfoam-2512)
> cannot find file "/home/rsmyth/nixpkgs/system/controlDict"
> 
>     From virtual Foam::autoPtr<Foam::ISstream> Foam::fileOperations::uncollatedFileOperation::readStream(Foam::regIOobject&, const Foam::fileName&, const Foam::word&, bool) const
>     in file global/fileOperations/uncollatedFileOperation/uncollatedFileOperation.C at line 629.
> 
> FOAM exiting
> ```
>
> my guess is that's expected though.

Yes, that is expected if you haven't set up a simulation.
